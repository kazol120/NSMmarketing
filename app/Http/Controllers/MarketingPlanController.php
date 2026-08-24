<?php

namespace App\Http\Controllers;

use App\Models\MarketingPlan;
use App\Models\ReadyProduct;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class MarketingPlanController extends Controller
{
    public function index(Request $request): Response
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $selectedUserId = $request->input('user_id');
        $dateFrom = $request->input('date_from');
        $dateTo = $request->input('date_to');

        $query = MarketingPlan::with(['user:id,name', 'readyProducts:id,name'])
            ->latest('plan_date')
            ->latest('id');

        if ($isMarketing) {
            $query->where('user_id', $user->id);
        } elseif ($selectedUserId) {
            $query->where('user_id', $selectedUserId);
        }

        if ($dateFrom) {
            $query->whereDate('plan_date', '>=', $dateFrom);
        }
        if ($dateTo) {
            $query->whereDate('plan_date', '<=', $dateTo);
        }

        $plans = $query->paginate(10)->withQueryString();

        $readyProducts = ReadyProduct::orderBy('name')->get(['id', 'name']);

        $officers = [];
        if (!$isMarketing) {
            $officers = User::whereHas('roles', function($q) {
                $q->where('slug', 'marketing');
            })->orderBy('name')->get(['id', 'name']);
        }

        return Inertia::render('MarketingPlans/Index', [
            'plans' => $plans,
            'readyProducts' => $readyProducts,
            'officers' => $officers,
            'filters' => [
                'user_id' => $selectedUserId ? (int)$selectedUserId : null,
                'date_from' => $dateFrom,
                'date_to' => $dateTo,
            ]
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'plan_date' => ['required', 'date'],
            'work_type' => ['required', 'in:field_marketing,official_work'],
            'product_ids' => ['required_if:work_type,field_marketing', 'array'],
            'product_ids.*' => ['exists:ready_products,id'],
            'product_notes' => ['nullable', 'array'],
            'notes' => ['nullable', 'string']
        ]);

        $plan = MarketingPlan::create([
            'user_id' => auth()->id(),
            'work_type' => $validated['work_type'],
            'plan_date' => $validated['plan_date'],
            'notes' => $validated['notes'] ?? null,
        ]);

        if ($validated['work_type'] === 'field_marketing' && !empty($validated['product_ids'])) {
            $syncData = [];
            $productNotes = $request->input('product_notes', []);
            foreach ($validated['product_ids'] as $productId) {
                $syncData[$productId] = [
                    'note' => $productNotes[$productId] ?? null
                ];
            }
            $plan->readyProducts()->sync($syncData);
        } else {
            $plan->readyProducts()->detach();
        }

        return redirect()->back()->with('success', 'Daily marketing plan created successfully!');
    }

    public function update(Request $request, MarketingPlan $marketingPlan)
    {
        // Restrict marketing officer to updating only their own plan
        if (auth()->user()->hasRole('marketing') && !auth()->user()->hasRole(['admin', 'manager']) && $marketingPlan->user_id !== auth()->id()) {
            abort(403, 'Unauthorized.');
        }

        $validated = $request->validate([
            'plan_date' => ['required', 'date'],
            'work_type' => ['required', 'in:field_marketing,official_work'],
            'product_ids' => ['required_if:work_type,field_marketing', 'array'],
            'product_ids.*' => ['exists:ready_products,id'],
            'product_notes' => ['nullable', 'array'],
            'notes' => ['nullable', 'string']
        ]);

        $marketingPlan->update([
            'work_type' => $validated['work_type'],
            'plan_date' => $validated['plan_date'],
            'notes' => $validated['notes'] ?? null,
        ]);

        if ($validated['work_type'] === 'field_marketing' && !empty($validated['product_ids'])) {
            $syncData = [];
            $productNotes = $request->input('product_notes', []);
            foreach ($validated['product_ids'] as $productId) {
                $syncData[$productId] = [
                    'note' => $productNotes[$productId] ?? null
                ];
            }
            $marketingPlan->readyProducts()->sync($syncData);
        } else {
            $marketingPlan->readyProducts()->detach();
        }

        return redirect()->back()->with('success', 'Daily marketing plan updated successfully!');
    }

    public function destroy(MarketingPlan $marketingPlan)
    {
        if (auth()->user()->hasRole('marketing') && !auth()->user()->hasRole(['admin', 'manager']) && $marketingPlan->user_id !== auth()->id()) {
            abort(403, 'Unauthorized.');
        }

        $marketingPlan->delete();

        return redirect()->back()->with('success', 'Daily marketing plan deleted successfully!');
    }
}
