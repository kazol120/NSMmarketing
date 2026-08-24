<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Role;
use App\Models\Permission;
use App\Models\ProjectCategory;
use App\Models\District;
use App\Models\Thana;
use App\Models\Area;
use App\Models\CustomerDesignation;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // 1. Create Permissions
        $permissions = [
            'manage_users' => 'Manage Users',
            'manage_categories' => 'Manage Project Categories',
            'submit_report' => 'Submit Daily Report',
            'view_all_reports' => 'View All Daily Reports',
            'view_own_reports' => 'View Own Daily Reports',
        ];

        $permissionModels = [];
        foreach ($permissions as $slug => $name) {
            $permissionModels[$slug] = Permission::firstOrCreate(
                ['slug' => $slug],
                ['name' => $name]
            );
        }

        // 2. Create Roles
        $roles = [
            'admin' => 'Administrator',
            'manager' => 'Marketing Manager',
            'marketing' => 'Marketing Officer',
        ];

        $roleModels = [];
        foreach ($roles as $slug => $name) {
            $roleModels[$slug] = Role::firstOrCreate(
                ['slug' => $slug],
                ['name' => $name]
            );
        }

        // 3. Assign Permissions to Roles
        $roleModels['admin']->permissions()->sync(array_values(array_map(fn($m) => $m->id, $permissionModels)));
        
        $roleModels['manager']->permissions()->sync([
            $permissionModels['manage_categories']->id,
            $permissionModels['submit_report']->id,
            $permissionModels['view_all_reports']->id,
            $permissionModels['view_own_reports']->id,
        ]);

        $roleModels['marketing']->permissions()->sync([
            $permissionModels['submit_report']->id,
            $permissionModels['view_own_reports']->id,
        ]);

        // 4. Create Seed Users
        $admin = User::firstOrCreate(
            ['email' => 'admin@nsm.com'],
            [
                'name' => 'Admin User',
                'password' => Hash::make('password'),
            ]
        );
        $admin->assignRole('admin');

        $manager = User::firstOrCreate(
            ['email' => 'manager@nsm.com'],
            [
                'name' => 'Manager User',
                'password' => Hash::make('password'),
            ]
        );
        $manager->assignRole('manager');

        $marketing1 = User::firstOrCreate(
            ['email' => 'marketing@nsm.com'],
            [
                'name' => 'Marketing Officer 1',
                'password' => Hash::make('password'),
            ]
        );
        $marketing1->assignRole('marketing');

        $marketing2 = User::firstOrCreate(
            ['email' => 'marketing2@nsm.com'],
            [
                'name' => 'Marketing Officer 2',
                'password' => Hash::make('password'),
            ]
        );
        $marketing2->assignRole('marketing');

        // 5. Create Default Project Categories
        $defaultCategories = [
            'Inventory',
            'Academic Management',
            'Attendance System',
            'Hotel Management',
            'Medical',
            'Hostel Management'
        ];

        foreach ($defaultCategories as $categoryName) {
            ProjectCategory::firstOrCreate(
                ['slug' => Str::slug($categoryName)],
                [
                    'name' => $categoryName,
                    'created_by' => $admin->id
                ]
            );
        }

        // 6. Seed Location Hierarchy (District -> Thana -> Area)
        $locations = [
            'Dhaka' => [
                'Dhanmondi' => ['Dhanmondi 32', 'Dhanmondi 15', 'Sobhanbag', 'Rangs Plaza'],
                'Gulshan' => ['Gulshan 1 Circle', 'Gulshan 2 Circle', 'Niketan', 'Baridhara'],
                'Uttara' => ['Sector 3', 'Sector 7', 'Sector 11', 'Sector 15'],
                'Mirpur' => ['Mirpur 1', 'Mirpur 10', 'Mirpur 12', 'Kazipara', 'Shewrapara'],
                'Motijheel' => ['Dilkusha', 'Fakirapool', 'Shapla Square']
            ],
            'Chittagong' => [
                'Kotwali' => ['Jubilee Road', 'Reazuddin Bazar', 'Station Road', 'New Market'],
                'Panchlaish' => ['2 No Gate', 'GEC Circle', 'Chawkbazar'],
                'Halishahar' => ['Block A', 'Block B', 'Noyabazar']
            ],
            'Sylhet' => [
                'Kotwali' => ['Zindabazar Point', 'Amberkhana', 'Bondorbazar', 'Chouhatta'],
                'Shahporan' => ['Shahi Eidgah', 'Kumarpara', 'Tilagarh']
            ],
            'Rajshahi' => [
                'Boalia' => ['Saheb Bazar', 'Alupatti', 'Shirodail'],
                'Motihar' => ['Rajshahi University Area', 'Kajla']
            ],
            'Khulna' => [
                'Sonadanga' => ['Sonadanga Bus Terminal Area', 'Majid Sarani'],
                'Khalishpur' => ['People\'s Gate', 'Khalishpur New Market']
            ],
            'Rangpur' => [
                'Rangpur Sadar' => ['Hajirhat', 'Haragachh', 'Kotwali', 'Mahiganj', 'Parshuram', 'Tajhat']
            ]
        ];

        foreach ($locations as $districtName => $thanas) {
            $district = District::firstOrCreate(['name' => $districtName]);
            
            foreach ($thanas as $thanaName => $areas) {
                $thana = Thana::firstOrCreate([
                    'district_id' => $district->id,
                    'name' => $thanaName
                ]);

                foreach ($areas as $areaName) {
                    Area::firstOrCreate([
                        'thana_id' => $thana->id,
                        'name' => $areaName
                    ]);
                }
            }
        }

        // 7. Seed Customer Designations
        $defaultDesignations = [
            'Proprietor',
            'Purchase Manager',
            'Managing Director',
            'Store Keeper',
            'Executive Officer',
            'General Manager',
            'Owner'
        ];

        foreach ($defaultDesignations as $designationName) {
            CustomerDesignation::firstOrCreate(['name' => $designationName]);
        }
    }
}
