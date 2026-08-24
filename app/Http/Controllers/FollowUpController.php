<?php

namespace App\Http\Controllers;

use App\Models\FollowUp;
use App\Models\DailyReport;
use App\Models\ReportStatusHistory;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Inertia\Inertia;
use Inertia\Response;

class FollowUpController extends Controller
{
    public function index(Request $request): Response
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $query = FollowUp::query()
            ->with([
                'dailyReport' => function ($q) {
                    $q->with(['category:id,name', 'area.thana.district', 'customerDesignation:id,name']);
                },
                'user:id,name'
            ]);

        // Scoped for marketing officer
        if ($isMarketing) {
            $query->whereHas('dailyReport', function ($q) use ($user) {
                $q->where('user_id', $user->id);
            });
        }

        // Apply Search Filter
        if ($search = $request->input('search')) {
            $query->where(function ($q) use ($search) {
                $q->where('remarks', 'like', "%{$search}%")
                  ->orWhereHas('dailyReport', function ($q) use ($search) {
                      $q->where('customer_name', 'like', "%{$search}%")
                        ->orWhere('phone_number', 'like', "%{$search}%")
                        ->orWhere('store_or_organization_name', 'like', "%{$search}%");
                  });
            });
        }

        // Apply Date Filters
        if ($dateFrom = $request->input('date_from')) {
            $query->whereDate('follow_up_date', '>=', $dateFrom);
        }
        if ($dateTo = $request->input('date_to')) {
            $query->whereDate('follow_up_date', '<=', $dateTo);
        }

        $followUps = $query->latest('follow_up_date')
            ->latest('id')
            ->paginate(10)
            ->withQueryString();

        return Inertia::render('FollowUps/Index', [
            'followUps' => $followUps,
            'filters' => $request->only(['search', 'date_from', 'date_to']),
        ]);
    }

    public function searchReports(Request $request): JsonResponse
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $query = DailyReport::query()
            ->with(['category:id,name', 'area.thana.district', 'customerDesignation:id,name']);

        if ($isMarketing) {
            $query->where('user_id', $user->id);
        }

        if ($q = $request->input('q')) {
            $query->where(function ($sub) use ($q) {
                $sub->where('customer_name', 'like', "%{$q}%")
                    ->orWhere('phone_number', 'like', "%{$q}%")
                    ->orWhere('store_or_organization_name', 'like', "%{$q}%");
            });
        }

        $reports = $query->latest('report_date')->limit(10)->get();

        return response()->json($reports);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'daily_report_id' => ['required', 'exists:daily_reports,id'],
            'follow_up_date' => ['required', 'date'],
            'next_follow_up_date' => ['nullable', 'date'],
            'remarks' => ['required', 'string'],
            'signal' => ['nullable', 'in:red,blue,green'],
        ]);

        $report = DailyReport::findOrFail($validated['daily_report_id']);

        $followUp = FollowUp::create([
            'daily_report_id' => $report->id,
            'user_id' => auth()->id(),
            'follow_up_date' => $validated['follow_up_date'],
            'next_follow_up_date' => $validated['next_follow_up_date'] ?? null,
            'remarks' => $validated['remarks'],
            'signal' => $validated['signal'] ?? $report->signal,
        ]);

        // If signal light was updated, update parent report and log status history
        if (!empty($validated['signal']) && $validated['signal'] !== $report->signal) {
            $oldSignal = $report->signal;
            $newSignal = $validated['signal'];

            $report->update(['signal' => $newSignal]);

            ReportStatusHistory::create([
                'daily_report_id' => $report->id,
                'user_id' => auth()->id(),
                'from_signal' => $oldSignal,
                'to_signal' => $newSignal
            ]);
        }

        return redirect()->back()
            ->with('success', 'Follow up entry recorded successfully!');
    }

    public function update(Request $request, int $id)
    {
        $followUp = FollowUp::with('dailyReport')->findOrFail($id);

        $validated = $request->validate([
            'follow_up_date' => ['required', 'date'],
            'next_follow_up_date' => ['nullable', 'date'],
            'remarks' => ['required', 'string'],
            'signal' => ['nullable', 'in:red,blue,green'],
        ]);

        $followUp->update([
            'follow_up_date' => $validated['follow_up_date'],
            'next_follow_up_date' => $validated['next_follow_up_date'] ?? null,
            'remarks' => $validated['remarks'],
            'signal' => $validated['signal'] ?? $followUp->signal,
        ]);

        // If signal light was updated, update parent report and log status history
        $report = $followUp->dailyReport;
        if ($report && !empty($validated['signal']) && $validated['signal'] !== $report->signal) {
            $oldSignal = $report->signal;
            $newSignal = $validated['signal'];

            $report->update(['signal' => $newSignal]);

            ReportStatusHistory::create([
                'daily_report_id' => $report->id,
                'user_id' => auth()->id(),
                'from_signal' => $oldSignal,
                'to_signal' => $newSignal
            ]);
        }

        return redirect()->back()
            ->with('success', 'Follow up entry updated successfully!');
    }
}
