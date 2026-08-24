<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DailyReportController;
use App\Http\Controllers\FollowUpController;
use App\Http\Controllers\ProjectCategoryController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\LocationController;
use App\Http\Controllers\LocationManagerController;
use App\Http\Controllers\CustomerReportController;
use App\Http\Controllers\MonthlyPaymentController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ReadyProductController;
use App\Http\Controllers\MarketingPlanController;
use App\Http\Controllers\MarketingPlanReportController;
use Illuminate\Support\Facades\Route;

// Guest Routes
Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLoginForm'])->name('login');
    Route::post('/login', [AuthController::class, 'login']);
});

// Authenticated Routes
Route::middleware('auth')->group(function () {
    // Logout
    Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

    // Dashboard redirect or direct index
    Route::get('/', function () {
        return redirect('/dashboard');
    });
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

    // Daily Reports
    Route::get('/reports', [DailyReportController::class, 'index'])->name('reports.index');
    Route::get('/reports/create', [DailyReportController::class, 'create'])->name('reports.create');
    Route::post('/reports', [DailyReportController::class, 'store'])->name('reports.store');
    Route::patch('/reports/{id}/signal', [DailyReportController::class, 'updateSignal'])->name('reports.update-signal');

    // Follow Up System
    Route::get('/follow-ups', [FollowUpController::class, 'index'])->name('follow-ups.index');
    Route::post('/follow-ups', [FollowUpController::class, 'store'])->name('follow-ups.store');
    Route::put('/follow-ups/{id}', [FollowUpController::class, 'update'])->name('follow-ups.update');
    Route::get('/api/reports/search', [FollowUpController::class, 'searchReports']);

    // Customer Reports
    Route::get('/customer-reports', [CustomerReportController::class, 'index'])->name('customer-reports.index');
    Route::get('/customer-reports/export-csv', [CustomerReportController::class, 'exportCsv'])->name('customer-reports.export-csv');
    Route::get('/customer-reports/print', [CustomerReportController::class, 'printReport'])->name('customer-reports.print');

    // Monthly Payments (Green Signal Clients)
    Route::get('/monthly-payments', [MonthlyPaymentController::class, 'index'])->name('monthly-payments.index');
    Route::post('/monthly-payments', [MonthlyPaymentController::class, 'store'])->name('monthly-payments.store');
    Route::delete('/monthly-payments/{id}', [MonthlyPaymentController::class, 'destroy'])->name('monthly-payments.destroy');

    // Profile Settings
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::put('/profile', [ProfileController::class, 'update'])->name('profile.update');

    // Project Categories (Admins & Managers)
    Route::get('/categories', [ProjectCategoryController::class, 'index'])->name('categories.index');
    Route::post('/categories', [ProjectCategoryController::class, 'store'])->name('categories.store');

    // Ready Products
    Route::get('/ready-products', [ReadyProductController::class, 'index'])->name('ready-products.index');
    Route::post('/ready-products', [ReadyProductController::class, 'store'])->name('ready-products.store');
    Route::put('/ready-products/{readyProduct}', [ReadyProductController::class, 'update'])->name('ready-products.update');
    Route::delete('/ready-products/{readyProduct}', [ReadyProductController::class, 'destroy'])->name('ready-products.destroy');

    // Daily Marketing Plans
    Route::get('/marketing-plans', [MarketingPlanController::class, 'index'])->name('marketing-plans.index');
    Route::post('/marketing-plans', [MarketingPlanController::class, 'store'])->name('marketing-plans.store');
    Route::put('/marketing-plans/{marketingPlan}', [MarketingPlanController::class, 'update'])->name('marketing-plans.update');
    Route::delete('/marketing-plans/{marketingPlan}', [MarketingPlanController::class, 'destroy'])->name('marketing-plans.destroy');

    // Marketing Plan Report
    Route::get('/marketing-plan-report', [MarketingPlanReportController::class, 'index'])->name('marketing-plan-report.index');

    // Users (Admin Only)
    Route::get('/users', [UserController::class, 'index'])->name('users.index');
    Route::post('/users', [UserController::class, 'store'])->name('users.store');
    Route::put('/users/{id}', [UserController::class, 'update'])->name('users.update');

    // Location APIs (Accessible by all logged in users for reporting)
    Route::get('/api/districts', [LocationController::class, 'getDistricts']);
    Route::post('/api/districts', [LocationController::class, 'storeDistrict']);
    Route::post('/api/thanas', [LocationController::class, 'storeThana']);
    Route::post('/api/areas', [LocationController::class, 'storeArea']);
    Route::post('/api/project-categories', [ProjectCategoryController::class, 'storeApi']);
    Route::post('/api/customer-designations', [DailyReportController::class, 'storeDesignationApi']);
    Route::get('/api/districts/{districtId}/thanas', [LocationController::class, 'getThanas']);
    Route::get('/api/thanas/{thanaId}/areas', [LocationController::class, 'getAreas']);

    // Location Management CRUD (Admins & Managers)
    Route::middleware('permission:manage_categories')->group(function () {
        Route::get('/locations', [LocationManagerController::class, 'index'])->name('locations.index');
        
        // Districts
        Route::post('/locations/districts', [LocationManagerController::class, 'storeDistrict']);
        Route::put('/locations/districts/{id}', [LocationManagerController::class, 'updateDistrict']);
        Route::delete('/locations/districts/{id}', [LocationManagerController::class, 'destroyDistrict']);

        // Thanas
        Route::post('/locations/thanas', [LocationManagerController::class, 'storeThana']);
        Route::put('/locations/thanas/{id}', [LocationManagerController::class, 'updateThana']);
        Route::delete('/locations/thanas/{id}', [LocationManagerController::class, 'destroyThana']);

        // Areas
        Route::post('/locations/areas', [LocationManagerController::class, 'storeArea']);
        Route::put('/locations/areas/{id}', [LocationManagerController::class, 'updateArea']);
        Route::delete('/locations/areas/{id}', [LocationManagerController::class, 'destroyArea']);
    });
});


