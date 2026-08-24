<?php

namespace App\Http\Controllers;

use App\Models\District;
use App\Models\Thana;
use App\Models\Area;
use Illuminate\Http\Request;
use Illuminate\Database\QueryException;
use Inertia\Inertia;
use Inertia\Response;

class LocationManagerController extends Controller
{
    public function index(): Response
    {
        $districts = District::orderBy('name')->get();
        
        return Inertia::render('Locations/Index', [
            'initialDistricts' => $districts
        ]);
    }

    // --- DISTRICT CRUD ---
    public function storeDistrict(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:districts,name'],
        ]);

        District::create($validated);

        return redirect()->back()
            ->with('success', 'District created successfully!');
    }

    public function updateDistrict(Request $request, int $id)
    {
        $district = District::findOrFail($id);
        
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:districts,name,' . $id],
        ]);

        $district->update($validated);

        return redirect()->back()
            ->with('success', 'District updated successfully!');
    }

    public function destroyDistrict(int $id)
    {
        $district = District::findOrFail($id);
        
        try {
            $district->delete();
            return redirect()->back()
                ->with('success', 'District and all its thanas/areas deleted successfully!');
        } catch (QueryException $e) {
            return redirect()->back()
                ->with('error', 'Cannot delete district: Some areas in this district are linked to active reports.');
        }
    }

    // --- THANA CRUD ---
    public function storeThana(Request $request)
    {
        $validated = $request->validate([
            'district_id' => ['required', 'exists:districts,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        // Check uniqueness for this district
        $exists = Thana::where('district_id', $validated['district_id'])
            ->where('name', $validated['name'])
            ->exists();

        if ($exists) {
            return redirect()->back()->withErrors(['name' => 'This Thana already exists in this district.']);
        }

        Thana::create($validated);

        return redirect()->back()
            ->with('success', 'Thana created successfully!');
    }

    public function updateThana(Request $request, int $id)
    {
        $thana = Thana::findOrFail($id);
        
        $validated = $request->validate([
            'district_id' => ['required', 'exists:districts,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        $exists = Thana::where('district_id', $validated['district_id'])
            ->where('name', $validated['name'])
            ->where('id', '!=', $id)
            ->exists();

        if ($exists) {
            return redirect()->back()->withErrors(['name' => 'This Thana already exists in this district.']);
        }

        $thana->update($validated);

        return redirect()->back()
            ->with('success', 'Thana updated successfully!');
    }

    public function destroyThana(int $id)
    {
        $thana = Thana::findOrFail($id);

        try {
            $thana->delete();
            return redirect()->back()
                ->with('success', 'Thana and all its areas deleted successfully!');
        } catch (QueryException $e) {
            return redirect()->back()
                ->with('error', 'Cannot delete thana: Some areas in this thana are linked to active reports.');
        }
    }

    // --- AREA CRUD ---
    public function storeArea(Request $request)
    {
        $validated = $request->validate([
            'thana_id' => ['required', 'exists:thanas,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        $exists = Area::where('thana_id', $validated['thana_id'])
            ->where('name', $validated['name'])
            ->exists();

        if ($exists) {
            return redirect()->back()->withErrors(['name' => 'This Area already exists in this Thana.']);
        }

        Area::create($validated);

        return redirect()->back()
            ->with('success', 'Area created successfully!');
    }

    public function updateArea(Request $request, int $id)
    {
        $area = Area::findOrFail($id);
        
        $validated = $request->validate([
            'thana_id' => ['required', 'exists:thanas,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        $exists = Area::where('thana_id', $validated['thana_id'])
            ->where('name', $validated['name'])
            ->where('id', '!=', $id)
            ->exists();

        if ($exists) {
            return redirect()->back()->withErrors(['name' => 'This Area already exists in this Thana.']);
        }

        $area->update($validated);

        return redirect()->back()
            ->with('success', 'Area updated successfully!');
    }

    public function destroyArea(int $id)
    {
        $area = Area::findOrFail($id);

        try {
            $area->delete();
            return redirect()->back()
                ->with('success', 'Area deleted successfully!');
        } catch (QueryException $e) {
            return redirect()->back()
                ->with('error', 'Cannot delete this area: It is currently linked to daily marketing reports.');
        }
    }
}
