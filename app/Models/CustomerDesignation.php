<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class CustomerDesignation extends Model
{
    protected $fillable = ['name'];

    public function reports(): HasMany
    {
        return $this->hasMany(DailyReport::class, 'customer_designation_id');
    }
}
