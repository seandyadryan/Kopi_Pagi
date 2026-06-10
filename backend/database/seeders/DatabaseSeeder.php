<?php

namespace Database\Seeders;

use App\Models\Customer;
use App\Models\Product;
use App\Models\Store;
use App\Models\Voucher;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        Store::updateOrCreate(
            ['name' => 'Paus Rawamangun'],
            [
                'address' => 'Jl. Paus Raya, Rawamangun, Jakarta Timur',
                'distance_km' => 1.6,
                'is_nearest' => true,
                'is_busy' => true,
            ],
        );

        collect([
            ['Butterscotch Sea Salt Latte', 'Coffee', 33000, 'Best Seller', 0xFFDDEED3],
            ['Americano', 'Coffee', 23000, 'Top Ordered', 0xFFF1DFCA],
            ['Iced Dark Chocolate', 'Chocolate', 41000, 'Most Popular', 0xFFD7F3E6],
            ['Matcha Cloud', 'Non Coffee', 37000, 'Most Popular', 0xFFE8D3C2],
            ['Caramel Macchiato', 'Coffee', 39000, 'Signature', 0xFFEDE7C8],
            ['Sunny Lemon Coffee', 'Seasonal', 35000, 'New', 0xFFFFF2C7],
        ])->each(fn (array $product) => Product::updateOrCreate(
            ['name' => $product[0]],
            [
                'category' => $product[1],
                'price' => $product[2],
                'badge' => $product[3],
                'background_color' => $product[4],
                'is_active' => true,
            ],
        ));

        collect([
            ['New User Voucher - Diskon 20% hingga Rp50K', 'Tanpa min. belanja', '2026-07-09', '-', 'percentage', 20],
            ['Gratis Up Size untuk Pick Up', 'Berlaku untuk minuman favorit', '2026-06-30', 'Rp 35.000', 'fixed', 12000],
            ['Cashback Poin Kopi Pagi', 'Dapatkan 5 poin tambahan', '2026-07-15', 'Rp 50.000', 'points', 5],
        ])->each(fn (array $voucher) => Voucher::updateOrCreate(
            ['title' => $voucher[0]],
            [
                'subtitle' => $voucher[1],
                'expired_at' => $voucher[2],
                'minimum_spend' => $voucher[3],
                'discount_type' => $voucher[4],
                'discount_value' => $voucher[5],
                'is_active' => true,
            ],
        ));

        Customer::updateOrCreate(
            ['phone' => '+6285179939024'],
            ['name' => 'SEANDY ADRYAN', 'points' => 5],
        );
    }
}
