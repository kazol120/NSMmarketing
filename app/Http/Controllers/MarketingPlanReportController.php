<?php

namespace App\Http\Controllers;

use App\Models\MarketingPlan;
use App\Models\ReadyProduct;
use App\Models\User;
use Illuminate\Http\Request;
use Inertia\Inertia;
use Inertia\Response;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;

class MarketingPlanReportController extends Controller
{
    public function index(Request $request): Response
    {
        $user = auth()->user();
        $isMarketing = $user->hasRole('marketing') && !$user->hasRole(['admin', 'manager']);

        $selectedUserId = $request->input('user_id');
        $dateFrom = $request->filled('date_from') ? $request->input('date_from') : Carbon::now()->startOfMonth()->toDateString();
        $dateTo = $request->filled('date_to') ? $request->input('date_to') : Carbon::now()->endOfMonth()->toDateString();

        $query = MarketingPlan::query();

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

        $plans = $query->get();
        $totalPlans = $plans->count();
        $fieldMarketingPlans = $plans->where('work_type', 'field_marketing')->count();
        $officialWorkPlans = $plans->where('work_type', 'official_work')->count();

        // Get list of plan IDs in current filter
        $planIds = $plans->pluck('id')->toArray();

        // Product wise stats calculation
        $products = ReadyProduct::orderBy('name')->get();

        $baseMarketingDays = $totalPlans;

        $productReport = $products->map(function ($product) use ($planIds, $baseMarketingDays) {
            $plansForProduct = MarketingPlan::with(['user:id,name', 'readyProducts:id,name'])
                ->whereIn('id', $planIds)
                ->whereHas('readyProducts', function ($q) use ($product) {
                    $q->where('ready_products.id', $product->id);
                })
                ->latest('plan_date')
                ->latest('id')
                ->get();

            $planItems = collect();

            foreach ($plansForProduct as $p) {
                // Check if specific pivot note exists for this product ID
                $targetProd = $p->readyProducts->firstWhere('id', $product->id);
                $pivotNote = $targetProd && $targetProd->pivot ? trim($targetProd->pivot->note ?? '') : '';

                if ($pivotNote !== '') {
                    $matchedNote = $pivotNote;
                } else {
                    // Fallback for older entries: match by product index line
                    $productIdsInPlan = $p->readyProducts->pluck('id')->toArray();
                    $prodIndex = array_search($product->id, $productIdsInPlan);
                    if ($prodIndex === false) {
                        $prodIndex = 0;
                    }

                    $rawNotes = trim($p->notes ?? '');
                    if ($rawNotes !== '') {
                        $lines = array_values(array_filter(array_map('trim', preg_split('/\r\n|\r|\n/', $rawNotes))));
                        if (isset($lines[$prodIndex])) {
                            $matchedNote = $lines[$prodIndex];
                        } else {
                            $commaItems = array_values(array_filter(array_map('trim', preg_split('/[\r\n,]+/', $rawNotes))));
                            if (isset($commaItems[$prodIndex])) {
                                $matchedNote = $commaItems[$prodIndex];
                            } elseif (!empty($lines)) {
                                $matchedNote = $lines[count($lines) - 1];
                            } else {
                                $matchedNote = 'No specific notes entered';
                            }
                        }
                    } else {
                        $matchedNote = 'No specific notes entered';
                    }
                }

                $planItems->push([
                    'id' => $p->id . '_' . $product->id,
                    'product_name' => $product->name,
                    'officer_name' => $p->user ? $p->user->name : 'Unknown Officer',
                    'plan_date' => $p->plan_date ? $p->plan_date->format('Y-m-d') : null,
                    'created_at' => $p->created_at ? $p->created_at->toISOString() : null,
                    'notes' => $matchedNote,
                ]);
            }

            $targetCount = $planItems->count();
            $percentage = $baseMarketingDays > 0 ? round(($targetCount / $baseMarketingDays) * 100, 1) : 0;

            return [
                'id' => $product->id,
                'name' => $product->name,
                'target_count' => $targetCount,
                'percentage' => $percentage,
                'plans' => $planItems
            ];
        })->sortByDesc('target_count')->values();

        $officers = [];
        if (!$isMarketing) {
            $officers = User::whereHas('roles', function($q) {
                $q->where('slug', 'marketing');
            })->orderBy('name')->get(['id', 'name']);
        }

        $officialWorkDetails = $plans->where('work_type', 'official_work')->map(function ($p) {
            return [
                'id' => $p->id,
                'officer_name' => $p->user ? $p->user->name : 'Unknown Officer',
                'plan_date' => $p->plan_date ? $p->plan_date->format('Y-m-d') : null,
                'created_at' => $p->created_at ? $p->created_at->toISOString() : null,
                'notes' => $p->notes ?: 'No description provided',
            ];
        })->values();

        return Inertia::render('MarketingPlanReport/Index', [
            'summary' => [
                'total_plans' => $totalPlans,
                'field_marketing_plans' => $fieldMarketingPlans,
                'official_work_plans' => $officialWorkPlans,
                'targeted_products_count' => $productReport->where('target_count', '>', 0)->count(),
            ],
            'productReport' => $productReport,
            'officialWorkDetails' => $officialWorkDetails,
            'officers' => $officers,
            'filters' => [
                'user_id' => $selectedUserId ? (int)$selectedUserId : null,
                'date_from' => $dateFrom,
                'date_to' => $dateTo,
            ]
        ]);
    }
}
