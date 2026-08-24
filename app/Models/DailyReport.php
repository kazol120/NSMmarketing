<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DailyReport extends Model
{
    protected $fillable = [
        'user_id',
        'customer_name',
        'phone_number',
        'area_id',
        'store_or_organization_name',
        'ward_no',
        'address',
        'customer_designation_id',
        'project_category_id',
        'signal',
        'report_date',
        'notes'
    ];

    protected $casts = [
        'report_date' => 'date',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function category(): BelongsTo
    {
        return $this->belongsTo(ProjectCategory::class, 'project_category_id');
    }

    public function area(): BelongsTo
    {
        return $this->belongsTo(Area::class);
    }

    public function customerDesignation(): BelongsTo
    {
        return $this->belongsTo(CustomerDesignation::class, 'customer_designation_id');
    }

    public function statusHistories(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(ReportStatusHistory::class, 'daily_report_id');
    }

    public function followUps(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(FollowUp::class, 'daily_report_id');
    }

    public function monthlyPayments(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(MonthlyPayment::class, 'daily_report_id');
    }
}
