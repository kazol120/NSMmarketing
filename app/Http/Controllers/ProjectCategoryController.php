<?php

namespace App\Http\Controllers;

use App\Models\ProjectCategory;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Inertia\Inertia;
use Inertia\Response;

class ProjectCategoryController extends Controller
{
    public function index(): Response
    {
        $categories = ProjectCategory::with('creator:id,name')
            ->withCount('reports')
            ->orderBy('name')
            ->get();

        return Inertia::render('ProjectCategories/Index', [
            'categories' => $categories,
            'canManage' => auth()->user()->hasPermission('manage_categories')
        ]);
    }

    public function store(Request $request)
    {
        if (!auth()->user()->hasPermission('manage_categories')) {
            abort(403, 'Unauthorized.');
        }

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:project_categories,name'],
        ]);

        ProjectCategory::create([
            'name' => $validated['name'],
            'slug' => Str::slug($validated['name']),
            'created_by' => auth()->id()
        ]);

        return redirect()->back()
            ->with('success', 'Project category created successfully!');
    }

    public function storeApi(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:project_categories,name'],
        ]);

        $category = ProjectCategory::create([
            'name' => $validated['name'],
            'slug' => Str::slug($validated['name']),
            'created_by' => auth()->id()
        ]);

        return response()->json([
            'category' => $category,
            'message' => 'Project category created successfully'
        ], 201);
    }
}
