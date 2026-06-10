<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Voucher extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'subtitle',
        'expired_at',
        'minimum_spend',
        'discount_type',
        'discount_value',
        'is_active',
    ];

    protected $casts = [
        'expired_at' => 'date',
        'discount_value' => 'integer',
        'is_active' => 'boolean',
    ];
}
