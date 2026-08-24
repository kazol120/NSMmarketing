<?php

namespace App\Http\Controllers;

use App\Models\DailyReport;
use App\Models\ProjectCategory;
use App\Models\District;
use App\Models\Thana;
use App\Models\Area;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class CustomerReportController extends Controller
{
    private function buildFilteredQuery(Request $request)
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $query = DailyReport::query()
            ->with([
                'category:id,name', 
                'user:id,name', 
                'area.thana.district', 
                'customerDesignation:id,name',
                'followUps' => function ($q) {
                    $q->with('user:id,name')->latest('follow_up_date')->latest('id');
                }
            ]);

        // Limit marketing officers to their own submissions
        if ($isMarketing) {
            $query->where('user_id', $user->id);
        }

        // Apply Search Keywords Filter
        if ($search = $request->input('search')) {
            $query->where(function ($q) use ($search) {
                $q->where('customer_name', 'like', "%{$search}%")
                  ->orWhere('phone_number', 'like', "%{$search}%")
                  ->orWhere('store_or_organization_name', 'like', "%{$search}%")
                  ->orWhere('address', 'like', "%{$search}%")
                  ->orWhere('ward_no', 'like', "%{$search}%")
                  ->orWhereHas('area', function ($q) use ($search) {
                      $q->where('name', 'like', "%{$search}%")
                        ->orWhereHas('thana', function ($q) use ($search) {
                            $q->where('name', 'like', "%{$search}%")
                              ->orWhereHas('district', function ($q) use ($search) {
                                  $q->where('name', 'like', "%{$search}%");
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

        // Apply Date Filters
        if ($dateFrom = $request->input('date_from')) {
            $query->whereDate('report_date', '>=', $dateFrom);
        }
        if ($dateTo = $request->input('date_to')) {
            $query->whereDate('report_date', '<=', $dateTo);
        }

        return $query;
    }

    public function index(Request $request): Response
    {
        $query = $this->buildFilteredQuery($request);

        $reports = $query->latest('report_date')
            ->latest('id')
            ->paginate(20)
            ->withQueryString();

        $categories = ProjectCategory::orderBy('name')->get(['id', 'name']);

        return Inertia::render('CustomerReports/Index', [
            'reports' => $reports,
            'categories' => $categories,
            'filters' => $request->only(['search', 'category_id', 'district_id', 'thana_id', 'area_id', 'signal', 'date_from', 'date_to']),
        ]);
    }

    public function exportCsv(Request $request)
    {
        $query = $this->buildFilteredQuery($request);
        $reports = $query->latest('report_date')->latest('id')->get();

        $fileName = 'customer_report_' . now()->format('Y-m-d_H-i-s') . '.csv';

        $headers = [
            'Content-Type' => 'text/csv',
            'Content-Disposition' => 'attachment; filename="' . $fileName . '"',
            'Pragma' => 'no-cache',
            'Cache-Control' => 'must-revalidate, post-check=0, pre-check=0',
            'Expires' => '0'
        ];

        $callback = function () use ($reports) {
            $file = fopen('php://output', 'w');
            
            // UTF-8 BOM for Excel double-click compliance
            fputs($file, "\xEF\xBB\xBF");

            // Header row
            fputcsv($file, [
                'Customer Name',
                'Designation',
                'Phone Number',
                'Project Category Type',
                'Store / Organization',
                'Ward No',
                'Address',
                'Area',
                'Thana',
                'District',
                'Progress Status',
                'Report Date',
                'Officer'
            ]);

            foreach ($reports as $report) {
                fputcsv($file, [
                    $report->customer_name,
                    $report->customerDesignation?->name ?? 'N/A',
                    $report->phone_number,
                    $report->category?->name ?? 'N/A',
                    $report->store_or_organization_name,
                    $report->ward_no ?? 'N/A',
                    $report->address,
                    $report->area?->name ?? 'N/A',
                    $report->area?->thana?->name ?? 'N/A',
                    $report->area?->thana?->district?->name ?? 'N/A',
                    strtoupper($report->signal),
                    $report->report_date instanceof \Carbon\Carbon ? $report->report_date->format('Y-m-d') : substr($report->report_date, 0, 10),
                    $report->user?->name ?? 'N/A'
                ]);
            }

            fclose($file);
        };

        return response()->stream($callback, 200, $headers);
    }

    public function printReport(Request $request)
    {
        $query = $this->buildFilteredQuery($request);
        $reports = $query->latest('report_date')->latest('id')->get();

        return view('print-reports', [
            'reports' => $reports,
            'generatedAt' => now()->format('M d, Y h:i A'),
            'user' => auth()->user()->name
        ]);
    }
}
