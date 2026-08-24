<?php

namespace App\Http\Controllers;

use App\Models\District;
use App\Models\Thana;
use App\Models\Area;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class LocationController extends Controller
{
    public function getDistricts(): JsonResponse
    {
        $districts = District::orderBy('name')->get(['id', 'name']);
        return response()->json($districts);
    }

    public function getThanas(int $districtId): JsonResponse
    {
        $thanas = Thana::where('district_id', $districtId)
            ->orderBy('name')
            ->get(['id', 'name']);
            
        return response()->json($thanas);
    }

    public function getAreas(int $thanaId): JsonResponse
    {
        $areas = Area::where('thana_id', $thanaId)
            ->orderBy('name')
            ->get(['id', 'name']);
            
        return response()->json($areas);
    }

    public function storeDistrict(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:districts,name'],
        ]);

        $district = District::create($validated);

        return response()->json([
            'message' => 'District created successfully!',
            'district' => [
                'id' => $district->id,
                'name' => $district->name,
            ]
        ], 201);
    }

    public function storeThana(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'district_id' => ['required', 'exists:districts,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        $exists = Thana::where('district_id', $validated['district_id'])
            ->where('name', $validated['name'])
            ->exists();

        if ($exists) {
            return response()->json(['message' => 'This Thana already exists in this district.'], 422);
        }

        $thana = Thana::create($validated);

        return response()->json([
            'message' => 'Thana created successfully!',
            'thana' => [
                'id' => $thana->id,
                'name' => $thana->name,
                'district_id' => $thana->district_id,
            ]
        ], 201);
    }

    public function storeArea(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'thana_id' => ['required', 'exists:thanas,id'],
            'name' => ['required', 'string', 'max:255'],
        ]);

        $exists = Area::where('thana_id', $validated['thana_id'])
            ->where('name', $validated['name'])
            ->exists();

        if ($exists) {
            return response()->json(['message' => 'This Area already exists in this Thana.'], 422);
        }

        $area = Area::create($validated);

        return response()->json([
            'message' => 'Area created successfully!',
            'area' => [
                'id' => $area->id,
                'name' => $area->name,
                'thana_id' => $area->thana_id,
            ]
        ], 201);
    }
}
