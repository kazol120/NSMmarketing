<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Role;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Inertia\Inertia;
use Inertia\Response;

class UserController extends Controller
{
    public function index(): Response
    {
        if (!auth()->user()->hasRole('admin')) {
            abort(403, 'Unauthorized.');
        }

        $users = User::with('roles:id,name,slug')
            ->orderBy('name')
            ->get();

        $roles = Role::get(['id', 'name', 'slug']);

        return Inertia::render('Users/Index', [
            'users' => $users,
            'roles' => $roles
        ]);
    }

    public function store(Request $request)
    {
        if (!auth()->user()->hasRole('admin')) {
            abort(403, 'Unauthorized.');
        }

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:users,email'],
            'password' => ['required', 'string', 'min:8'],
            'role_slug' => ['required', 'exists:roles,slug'],
        ]);

        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
        ]);

        $user->assignRole($validated['role_slug']);

        return redirect()->back()
            ->with('success', 'User account created successfully!');
    }

    public function update(Request $request, int $id)
    {
        if (!auth()->user()->hasRole('admin')) {
            abort(403, 'Unauthorized.');
        }

        $user = User::findOrFail($id);

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:users,email,' . $user->id],
            'password' => ['nullable', 'string', 'min:8'],
            'role_slug' => ['required', 'exists:roles,slug'],
        ]);

        $user->name = $validated['name'];
        $user->email = $validated['email'];

        if (!empty($validated['password'])) {
            $user->password = Hash::make($validated['password']);
        }

        $user->save();

        $role = Role::where('slug', $validated['role_slug'])->first();
        if ($role) {
            $user->roles()->sync([$role->id]);
        }

        return redirect()->back()
            ->with('success', 'User account updated successfully!');
    }
}
