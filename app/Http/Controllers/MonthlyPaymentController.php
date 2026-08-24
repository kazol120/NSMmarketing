<?php

namespace App\Http\Controllers;

use App\Models\DailyReport;
use App\Models\MonthlyPayment;
use App\Models\ProjectCategory;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;

class MonthlyPaymentController extends Controller
{
    private function buildFilteredQuery(Request $request)
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        // Base Query strictly scoped to GREEN signal customers
        $query = DailyReport::query()
            ->where('signal', 'green')
            ->with([
                'category:id,name',
                'user:id,name',
                'area.thana.district',
                'customerDesignation:id,name',
                'monthlyPayments' => function ($q) {
                    $q->with('user:id,name')->latest('payment_date')->latest('id');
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

        return $query;
    }

    public function index(Request $request): Response
    {
        $selectedMonth = $request->input('month_year', now()->subMonth()->format('Y-m'));

        $query = $this->buildFilteredQuery($request);

        // Filter by monthly payment status if specified
        if ($paymentStatus = $request->input('payment_status')) {
            if ($paymentStatus === 'paid') {
                $query->whereHas('monthlyPayments', function ($q) use ($selectedMonth) {
                    $q->where('month_year', $selectedMonth)->where('payment_status', 'paid');
                });
            } elseif ($paymentStatus === 'pending') {
                $query->whereDoesntHave('monthlyPayments', function ($q) use ($selectedMonth) {
                    $q->where('month_year', $selectedMonth)->where('payment_status', 'paid');
                });
            } elseif ($paymentStatus === 'partial') {
                $query->whereHas('monthlyPayments', function ($q) use ($selectedMonth) {
                    $q->where('month_year', $selectedMonth)->where('payment_status', 'partial');
                });
            }
        }

        $reports = $query->latest('report_date')
            ->latest('id')
            ->paginate(15)
            ->withQueryString();

        // Calculate KPI summary metrics for the selected month
        $baseGreenQuery = $this->buildFilteredQuery($request);
        $totalGreenClients = (clone $baseGreenQuery)->count();

        $greenClientIds = (clone $baseGreenQuery)->pluck('id');

        $monthPayments = MonthlyPayment::whereIn('daily_report_id', $greenClientIds)
            ->where('month_year', $selectedMonth)
            ->get();

        $totalCollected = $monthPayments->where('payment_status', 'paid')->sum('amount');
        $paidClientsCount = $monthPayments->where('payment_status', 'paid')->pluck('daily_report_id')->unique()->count();
        $pendingClientsCount = max(0, $totalGreenClients - $paidClientsCount);

        $categories = ProjectCategory::orderBy('name')->get(['id', 'name']);

        return Inertia::render('MonthlyPayments/Index', [
            'reports' => $reports,
            'categories' => $categories,
            'selectedMonth' => $selectedMonth,
            'summary' => [
                'totalGreenClients' => $totalGreenClients,
                'totalCollected' => (float) $totalCollected,
                'paidClientsCount' => $paidClientsCount,
                'pendingClientsCount' => $pendingClientsCount,
            ],
            'filters' => $request->only(['search', 'category_id', 'district_id', 'thana_id', 'area_id', 'month_year', 'payment_status']),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'daily_report_id' => ['required', 'exists:daily_reports,id'],
            'month_year' => ['required', 'string', 'regex:/^\d{4}-\d{2}$/'],
            'payment_date' => ['required', 'date'],
            'amount' => ['required', 'numeric', 'min:0'],
            'payment_status' => ['required', 'in:paid,pending,partial'],
            'payment_method' => ['required', 'string', 'max:50'],
            'reference_no' => ['nullable', 'string', 'max:100'],
            'notes' => ['nullable', 'string'],
        ]);

        MonthlyPayment::updateOrCreate(
            [
                'daily_report_id' => $validated['daily_report_id'],
                'month_year' => $validated['month_year'],
            ],
            [
                'user_id' => auth()->id(),
                'payment_date' => $validated['payment_date'],
                'amount' => $validated['amount'],
                'payment_status' => $validated['payment_status'],
                'payment_method' => $validated['payment_method'],
                'reference_no' => $validated['reference_no'] ?? null,
                'notes' => $validated['notes'] ?? null,
            ]
        );

        return redirect()->back()
            ->with('success', 'Monthly payment record saved successfully!');
    }

    public function destroy(int $id)
    {
        $payment = MonthlyPayment::findOrFail($id);
        $payment->delete();

        return redirect()->back()
            ->with('success', 'Payment record deleted successfully!');
    }
}
