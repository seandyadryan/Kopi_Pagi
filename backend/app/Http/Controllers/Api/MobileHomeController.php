<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Store;
use App\Models\Voucher;
use Illuminate\Http\JsonResponse;

class MobileHomeController extends Controller
{
    public function __invoke(): JsonResponse
    {
        $store = Store::orderByDesc('is_nearest')->orderBy('distance_km')->first();

        return response()->json([
            'data' => [
                'store' => $store,
                'products' => Product::where('is_active', true)
                    ->orderBy('id')
                    ->get(),
                'vouchers' => Voucher::where('is_active', true)
                    ->orderBy('expired_at')
                    ->get()
                    ->map(fn (Voucher $voucher) => [
                        'id' => $voucher->id,
                        'title' => $voucher->title,
                        'subtitle' => $voucher->subtitle,
                        'expired_at' => optional($voucher->expired_at)->format('d M Y'),
                        'minimum_spend' => $voucher->minimum_spend,
                    ]),
            ],
        ]);
    }
}
