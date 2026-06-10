<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('stores', function (Blueprint $table): void {
            $table->id();
            $table->string('name', 140);
            $table->text('address')->nullable();
            $table->decimal('distance_km', 4, 1)->default(0);
            $table->boolean('is_nearest')->default(false);
            $table->boolean('is_busy')->default(false);
            $table->timestamps();
        });

        Schema::create('products', function (Blueprint $table): void {
            $table->id();
            $table->string('name', 160);
            $table->string('category', 80);
            $table->unsignedBigInteger('price');
            $table->string('badge', 80)->nullable();
            $table->unsignedBigInteger('background_color')->default(0xFFE7F3DF);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('vouchers', function (Blueprint $table): void {
            $table->id();
            $table->string('title', 180);
            $table->string('subtitle', 180)->nullable();
            $table->date('expired_at')->nullable();
            $table->string('minimum_spend', 60)->default('-');
            $table->string('discount_type', 40)->default('percentage');
            $table->unsignedInteger('discount_value')->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('customers', function (Blueprint $table): void {
            $table->id();
            $table->string('name', 120);
            $table->string('phone', 40)->unique();
            $table->unsignedInteger('points')->default(0);
            $table->timestamps();
        });

        Schema::create('orders', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('customer_id')->constrained()->cascadeOnDelete();
            $table->foreignId('store_id')->constrained()->restrictOnDelete();
            $table->string('order_number', 40)->unique();
            $table->string('fulfillment_type', 40)->default('pickup');
            $table->string('status', 40)->default('waiting_payment');
            $table->unsignedBigInteger('subtotal')->default(0);
            $table->unsignedBigInteger('bag_fee')->default(0);
            $table->unsignedBigInteger('discount')->default(0);
            $table->unsignedBigInteger('total')->default(0);
            $table->timestamps();
        });

        Schema::create('order_items', function (Blueprint $table): void {
            $table->id();
            $table->foreignId('order_id')->constrained()->cascadeOnDelete();
            $table->foreignId('product_id')->nullable()->constrained()->nullOnDelete();
            $table->string('product_name', 160);
            $table->string('size', 40);
            $table->unsignedInteger('quantity');
            $table->unsignedBigInteger('unit_price');
            $table->unsignedBigInteger('subtotal');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('order_items');
        Schema::dropIfExists('orders');
        Schema::dropIfExists('customers');
        Schema::dropIfExists('vouchers');
        Schema::dropIfExists('products');
        Schema::dropIfExists('stores');
    }
};
