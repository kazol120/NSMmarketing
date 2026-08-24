<?php

namespace App\Http\Controllers;

use App\Models\DailyReport;
use App\Models\ProjectCategory;
use App\Models\ReportStatusHistory;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;
use Illuminate\Support\Facades\DB;

class DashboardController extends Controller
{
    public function index(Request $request): Response
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $selectedUserId = $request->input('user_id');

        // Base query for reports depending on access rights
        $reportQuery = DailyReport::query();
        if ($isMarketing) {
            $reportQuery->where('user_id', $user->id);
        } elseif ($selectedUserId) {
            $reportQuery->where('user_id', $selectedUserId);
        }

        // Metrics calculations
        $totalReports = (clone $reportQuery)->count();
        $redCount = (clone $reportQuery)->where('signal', 'red')->count();
        $blueCount = (clone $reportQuery)->where('signal', 'blue')->count();
        $greenCount = (clone $reportQuery)->where('signal', 'green')->count();

        $totalCategories = ProjectCategory::count();

        // Get recent reports (last 5) with category, user and location details
        $recentReports = (clone $reportQuery)
            ->with(['category', 'user', 'area.thana.district', 'customerDesignation'])
            ->latest()
            ->limit(5)
            ->get();

        // Count of reports by category
        $categoryBreakdown = (clone $reportQuery)
            ->join('project_categories', 'daily_reports.project_category_id', '=', 'project_categories.id')
            ->select('project_categories.name as name', DB::raw('count(*) as value'))
            ->groupBy('project_categories.name')
            ->get();

        // Count of reports by area name (limit to top 5)
        $areaBreakdown = (clone $reportQuery)
            ->join('areas', 'daily_reports.area_id', '=', 'areas.id')
            ->join('thanas', 'areas.thana_id', '=', 'thanas.id')
            ->select(DB::raw("CONCAT(areas.name, ' (', thanas.name, ')') as name"), DB::raw('count(*) as value'))
            ->groupBy('areas.name', 'thanas.name')
            ->orderByDesc('value')
            ->limit(5)
            ->get();

        // 5. Day-wise current month progress (Stacked Bar Chart data)
        $currentMonthReports = (clone $reportQuery)
            ->whereMonth('report_date', now()->month)
            ->whereYear('report_date', now()->year)
            ->get();

        $daysInMonth = now()->daysInMonth;
        $monthProgress = [];

        for ($day = 1; $day <= $daysInMonth; $day++) {
            $monthProgress[$day] = [
                'day' => $day,
                'total' => 0,
                'green' => 0,
                'blue' => 0,
                'red' => 0,
            ];
        }

        foreach ($currentMonthReports as $report) {
            $date = \Carbon\Carbon::parse($report->report_date);
            $day = (int) $date->format('d');
            if (isset($monthProgress[$day])) {
                $monthProgress[$day]['total']++;
                $monthProgress[$day][$report->signal]++;
            }
        }

        $monthProgress = array_values($monthProgress);

        // 6. Month-wise current year progress (Stacked Bar Chart data)
        $currentYearReports = (clone $reportQuery)
            ->whereYear('report_date', now()->year)
            ->get();

        $yearProgress = [];
        $months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

        for ($m = 1; $m <= 12; $m++) {
            $yearProgress[$m] = [
                'month' => $m,
                'name' => $months[$m - 1],
                'total' => 0,
                'green' => 0,
                'blue' => 0,
                'red' => 0,
            ];
        }

        foreach ($currentYearReports as $report) {
            $date = \Carbon\Carbon::parse($report->report_date);
            $month = (int) $date->format('n');
            if (isset($yearProgress[$month])) {
                $yearProgress[$month]['total']++;
                $yearProgress[$month][$report->signal]++;
            }
        }

        $yearProgress = array_values($yearProgress);

        // 7. Status updates logs tracking (Day-wise changes in the current month)
        $statusChangesQuery = ReportStatusHistory::whereMonth('created_at', now()->month)
            ->whereYear('created_at', now()->year);
            
        // If marketing officer, restrict status update logs to their own reports
        if ($isMarketing) {
            $statusChangesQuery->whereHas('report', function($q) use ($user) {
                $q->where('user_id', $user->id);
            });
        }
        
        $statusChanges = $statusChangesQuery->get();
        $statusChangeProgress = [];

        for ($day = 1; $day <= $daysInMonth; $day++) {
            $statusChangeProgress[$day] = [
                'day' => $day,
                'total' => 0
            ];
        }

        foreach ($statusChanges as $change) {
            $day = (int) $change->created_at->format('d');
            if (isset($statusChangeProgress[$day])) {
                $statusChangeProgress[$day]['total']++;
            }
        }

        $statusChangeProgress = array_values($statusChangeProgress);

        $officers = [];
        if (!$isMarketing) {
            $officers = User::whereHas('roles', function($q) {
                $q->where('slug', 'marketing');
            })->orderBy('name')->get(['id', 'name']);
        }

        return Inertia::render('Dashboard', [
            'stats' => [
                'totalReports' => $totalReports,
                'redCount' => $redCount,
                'blueCount' => $blueCount,
                'greenCount' => $greenCount,
                'totalCategories' => $totalCategories,
            ],
            'recentReports' => $recentReports,
            'categoryBreakdown' => $categoryBreakdown,
            'areaBreakdown' => $areaBreakdown,
            'monthProgress' => $monthProgress,
            'yearProgress' => $yearProgress,
            'statusChangeProgress' => $statusChangeProgress,
            'officers' => $officers,
            'selectedUserId' => $selectedUserId ? (int)$selectedUserId : null,
        ]);
    }
}
