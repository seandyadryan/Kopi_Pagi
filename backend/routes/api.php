<?php

use App\Http\Controllers\Api\MobileHomeController;
use App\Http\Controllers\Api\OrderController;
use Illuminate\Support\Facades\Route;

Route::get('/mobile/home', MobileHomeController::class);
Route::apiResource('orders', OrderController::class)->only(['index', 'store', 'show']);
