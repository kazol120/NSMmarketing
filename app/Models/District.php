<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasManyThrough;

class District extends Model
{
    protected $fillable = ['name'];

    public function thanas(): HasMany
    {
        return $this->hasMany(Thana::class);
    }

    public function areas(): HasManyThrough
    {
        return $this->hasManyThrough(Area::class, Thana::class);
    }
}
