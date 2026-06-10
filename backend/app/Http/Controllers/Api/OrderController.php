<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Customer;
use App\Models\Order;
use App\Models\Product;
use App\Models\Store;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class OrderController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json([
            'data' => Order::with(['customer', 'store', 'items'])
                ->latest()
                ->paginate(20),
        ]);
    }

    public function show(Order $order): JsonResponse
    {
        return response()->json(['data' => $order->load(['customer', 'store', 'items'])]);
    }

    public function store(Request $request): JsonResponse
    {
        $payload = $request->validate([
            'customer_name' => ['required', 'string', 'max:120'],
            'customer_phone' => ['required', 'string', 'max:40'],
            'store_id' => ['required', 'exists:stores,id'],
            'need_bag' => ['boolean'],
            'items' => ['required', 'array', 'min:1'],
            'items.*.product_id' => ['required', 'exists:products,id'],
            'items.*.size' => ['required', 'string', 'max:40'],
            'items.*.quantity' => ['required', 'integer', 'min:1'],
        ]);

        $order = DB::transaction(function () use ($payload): Order {
            $customer = Customer::firstOrCreate(
                ['phone' => $payload['customer_phone']],
                ['name' => $payload['customer_name'], 'points' => 5],
            );

            $store = Store::findOrFail($payload['store_id']);
            $bagFee = ($payload['need_bag'] ?? false) ? 3000 : 0;
            $subtotal = 0;
            $items = [];

            foreach ($payload['items'] as $item) {
                $product = Product::findOrFail($item['product_id']);
                $lineSubtotal = $product->price * $item['quantity'];
                $subtotal += $lineSubtotal;
                $items[] = [
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'size' => $item['size'],
                    'quantity' => $item['quantity'],
                    'unit_price' => $product->price,
                    'subtotal' => $lineSubtotal,
                ];
            }

            $order = Order::create([
                'customer_id' => $customer->id,
                'store_id' => $store->id,
                'order_number' => 'KP-'.now()->format('Ymd').'-'.Str::upper(Str::random(5)),
                'fulfillment_type' => 'pickup',
                'status' => 'waiting_payment',
                'subtotal' => $subtotal,
                'bag_fee' => $bagFee,
                'discount' => 0,
                'total' => $subtotal + $bagFee,
            ]);

            $order->items()->createMany($items);

            return $order;
        });

        return response()->json(['data' => $order->load(['customer', 'store', 'items'])], 201);
    }
}
