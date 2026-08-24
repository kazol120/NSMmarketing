<?php

namespace App\Http\Controllers;

use App\Models\ReadyProduct;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class ReadyProductController extends Controller
{
    public function index(Request $request): Response
    {
        $search = $request->input('search');

        $query = ReadyProduct::with('creator:id,name')->latest();

        if ($search) {
            $query->where('name', 'like', "%{$search}%");
        }

        $products = $query->paginate(10)->withQueryString();

        return Inertia::render('ReadyProducts/Index', [
            'products' => $products,
            'filters' => [
                'search' => $search
            ]
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255']
        ]);

        ReadyProduct::create([
            'name' => $validated['name'],
            'created_by' => auth()->id()
        ]);

        return redirect()->back()->with('success', 'Ready product created successfully!');
    }

    public function update(Request $request, ReadyProduct $readyProduct)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255']
        ]);

        $readyProduct->update([
            'name' => $validated['name']
        ]);

        return redirect()->back()->with('success', 'Ready product updated successfully!');
    }

    public function destroy(ReadyProduct $readyProduct)
    {
        $readyProduct->delete();

        return redirect()->back()->with('success', 'Ready product deleted successfully!');
    }
}
