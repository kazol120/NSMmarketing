<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;

class MarketingPlan extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'work_type',
        'plan_date',
        'notes'
    ];

    protected $casts = [
        'plan_date' => 'date',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function readyProducts(): BelongsToMany
    {
        return $this->belongsToMany(ReadyProduct::class, 'marketing_plan_ready_product')->withPivot('note');
    }
}
