<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'category',
        'price',
        'badge',
        'background_color',
        'is_active',
    ];

    protected $casts = [
        'price' => 'integer',
        'background_color' => 'integer',
        'is_active' => 'boolean',
    ];
}
