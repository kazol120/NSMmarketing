<?php

namespace App\Http\Controllers;

use App\Models\DailyReport;
use App\Models\ProjectCategory;
use App\Models\CustomerDesignation;
use App\Models\ReportStatusHistory;
use App\Models\Area;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class DailyReportController extends Controller
{
    public function index(Request $request): Response
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $query = DailyReport::query()
            ->with([
                'category:id,name', 
                'user:id,name', 
                'area.thana.district', 
                'customerDesignation:id,name', 
                'statusHistories.user:id,name',
                'followUps' => function ($q) {
                    $q->with('user:id,name')->latest('follow_up_date')->latest('id');
                }
            ]);

        // Apply role filter
        if ($isMarketing) {
            $query->where('user_id', $user->id);
        }

        // Apply Search Filter (customer, phone, store, designation, area, thana, district)
        if ($search = $request->input('search')) {
            $query->where(function ($q) use ($search) {
                $q->where('customer_name', 'like', "%{$search}%")
                  ->orWhere('phone_number', 'like', "%{$search}%")
                  ->orWhere('store_or_organization_name', 'like', "%{$search}%")
                  ->orWhereHas('customerDesignation', function ($q) use ($search) {
                      $q->where('name', 'like', "%{$search}%");
                  })
                  ->orWhereHas('area', function ($areaQuery) use ($search) {
                      $areaQuery->where('name', 'like', "%{$search}%")
                                ->orWhereHas('thana', function ($thanaQuery) use ($search) {
                                    $thanaQuery->where('name', 'like', "%{$search}%")
                                               ->orWhereHas('district', function ($districtQuery) use ($search) {
                                                   $districtQuery->where('name', 'like', "%{$search}%");
                                               });
                                });
                  });
            });
        }

        // Apply Project Category Filter
        if ($categoryId = $request->input('category_id')) {
            $query->where('project_category_id', $categoryId);
        }

        // Apply District Filter
        if ($districtId = $request->input('district_id')) {
            $query->whereHas('area.thana', function ($q) use ($districtId) {
                $q->where('district_id', $districtId);
            });
        }

        // Apply Thana Filter
        if ($thanaId = $request->input('thana_id')) {
            $query->whereHas('area', function ($q) use ($thanaId) {
                $q->where('thana_id', $thanaId);
            });
        }

        // Apply Area Filter
        if ($areaId = $request->input('area_id')) {
            $query->where('area_id', $areaId);
        }

        // Apply Signal Filter
        if ($signal = $request->input('signal')) {
            $query->where('signal', $signal);
        }

        // Apply Date Filters (Default to Today if no explicit search/filters provided)
        $hasAnyFilter = $request->hasAny(['search', 'category_id', 'district_id', 'thana_id', 'area_id', 'signal', 'date_from', 'date_to', 'all']);

        $dateFrom = $request->input('date_from');
        $dateTo = $request->input('date_to');

        if (!$hasAnyFilter) {
            $today = now()->toDateString();
            $dateFrom = $today;
            $dateTo = $today;
            $request->merge(['date_from' => $today, 'date_to' => $today]);
        }

        if ($dateFrom) {
            $query->whereDate('report_date', '>=', $dateFrom);
        }
        if ($dateTo) {
            $query->whereDate('report_date', '<=', $dateTo);
        }

        $reports = $query->latest('report_date')
            ->latest('id')
            ->paginate(10)
            ->withQueryString();

        $categories = ProjectCategory::orderBy('name')->get(['id', 'name']);

        return Inertia::render('DailyReports/Index', [
            'reports' => $reports,
            'categories' => $categories,
            'filters' => $request->only(['search', 'category_id', 'district_id', 'thana_id', 'area_id', 'signal', 'date_from', 'date_to']),
        ]);
    }

    public function create(): Response
    {
        $categories = ProjectCategory::orderBy('name')->get(['id', 'name']);
        $designations = CustomerDesignation::orderBy('name')->get(['id', 'name']);
        
        return Inertia::render('DailyReports/Create', [
            'categories' => $categories,
            'designations' => $designations
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'customer_name' => ['required', 'string', 'max:255'],
            'phone_number' => ['required', 'string', 'max:11'],
            'area_id' => ['required', 'exists:areas,id'],
            'store_or_organization_name' => ['required', 'string', 'max:255'],
            'ward_no' => ['nullable', 'max:50'],
            'address' => ['required', 'string', 'max:255'],
            'customer_designation_id' => ['required', 'exists:customer_designations,id'],
            'project_category_id' => ['required', 'exists:project_categories,id'],
            'signal' => ['required', 'in:red,blue,green'],
            'report_date' => ['required', 'date'],
            'notes' => ['nullable', 'string'],
        ]);

        auth()->user()->reports()->create($validated);

        return redirect()->route('reports.index')
            ->with('success', 'Daily marketing report submitted successfully!');
    }

    public function updateSignal(Request $request, int $id)
    {
        $report = DailyReport::findOrFail($id);

        $validated = $request->validate([
            'signal' => ['required', 'in:red,blue,green'],
        ]);

        $oldSignal = $report->signal;
        $newSignal = $validated['signal'];

        if ($oldSignal !== $newSignal) {
            $report->update(['signal' => $newSignal]);

            // Record status update history log
            $report->statusHistories()->create([
                'user_id' => auth()->id(),
                'from_signal' => $oldSignal,
                'to_signal' => $newSignal
            ]);

            return redirect()->back()
                ->with('success', "Signal updated from {$oldSignal} to {$newSignal} successfully!");
        }

        return redirect()->back();
    }

    public function storeDesignationApi(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255', 'unique:customer_designations,name'],
        ]);

        $designation = \App\Models\CustomerDesignation::create([
            'name' => $validated['name']
        ]);

        return response()->json([
            'designation' => $designation,
            'message' => 'Customer designation created successfully'
        ], 201);
    }
}
