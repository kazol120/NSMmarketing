<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Area extends Model
{
    protected $fillable = ['thana_id', 'name'];

    public function thana(): BelongsTo
    {
        return $this->belongsTo(Thana::class);
    }

    public function reports(): HasMany
    {
        return $this->hasMany(DailyReport::class);
    }
}
