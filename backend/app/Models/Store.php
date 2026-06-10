<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Store extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'address',
        'distance_km',
        'is_nearest',
        'is_busy',
    ];

    protected $casts = [
        'distance_km' => 'decimal:1',
        'is_nearest' => 'boolean',
        'is_busy' => 'boolean',
    ];
}
