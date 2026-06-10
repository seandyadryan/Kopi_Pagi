CREATE DATABASE kopi_pagi;

\c kopi_pagi;

CREATE TABLE stores (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(140) NOT NULL,
    address TEXT,
    distance_km NUMERIC(4,1) NOT NULL DEFAULT 0,
    is_nearest BOOLEAN NOT NULL DEFAULT false,
    is_busy BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(160) NOT NULL,
    category VARCHAR(80) NOT NULL,
    price BIGINT NOT NULL,
    badge VARCHAR(80),
    background_color BIGINT NOT NULL DEFAULT 4293391327,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE TABLE vouchers (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(180) NOT NULL,
    subtitle VARCHAR(180),
    expired_at DATE,
    minimum_spend VARCHAR(60) NOT NULL DEFAULT '-',
    discount_type VARCHAR(40) NOT NULL DEFAULT 'percentage',
    discount_value INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    phone VARCHAR(40) NOT NULL UNIQUE,
    points INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
    store_id BIGINT NOT NULL REFERENCES stores(id) ON DELETE RESTRICT,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    fulfillment_type VARCHAR(40) NOT NULL DEFAULT 'pickup',
    status VARCHAR(40) NOT NULL DEFAULT 'waiting_payment',
    subtotal BIGINT NOT NULL DEFAULT 0,
    bag_fee BIGINT NOT NULL DEFAULT 0,
    discount BIGINT NOT NULL DEFAULT 0,
    total BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id BIGINT NULL REFERENCES products(id) ON DELETE SET NULL,
    product_name VARCHAR(160) NOT NULL,
    size VARCHAR(40) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price BIGINT NOT NULL,
    subtotal BIGINT NOT NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE INDEX idx_products_active ON products(is_active);
CREATE INDEX idx_vouchers_active ON vouchers(is_active);
CREATE INDEX idx_orders_status ON orders(status);

INSERT INTO stores (name, address, distance_km, is_nearest, is_busy, created_at, updated_at) VALUES
('Paus Rawamangun', 'Jl. Paus Raya, Rawamangun, Jakarta Timur', 1.6, true, true, NOW(), NOW());

INSERT INTO products (name, category, price, badge, background_color, is_active, created_at, updated_at) VALUES
('Butterscotch Sea Salt Latte', 'Coffee', 33000, 'Best Seller', 14544595, true, NOW(), NOW()),
('Americano', 'Coffee', 23000, 'Top Ordered', 15851466, true, NOW(), NOW()),
('Iced Dark Chocolate', 'Chocolate', 41000, 'Most Popular', 14152678, true, NOW(), NOW()),
('Matcha Cloud', 'Non Coffee', 37000, 'Most Popular', 15258562, true, NOW(), NOW()),
('Caramel Macchiato', 'Coffee', 39000, 'Signature', 15591368, true, NOW(), NOW()),
('Sunny Lemon Coffee', 'Seasonal', 35000, 'New', 16773831, true, NOW(), NOW());

INSERT INTO vouchers (title, subtitle, expired_at, minimum_spend, discount_type, discount_value, is_active, created_at, updated_at) VALUES
('New User Voucher - Diskon 20% hingga Rp50K', 'Tanpa min. belanja', '2026-07-09', '-', 'percentage', 20, true, NOW(), NOW()),
('Gratis Up Size untuk Pick Up', 'Berlaku untuk minuman favorit', '2026-06-30', 'Rp 35.000', 'fixed', 12000, true, NOW(), NOW()),
('Cashback Poin Kopi Pagi', 'Dapatkan 5 poin tambahan', '2026-07-15', 'Rp 50.000', 'points', 5, true, NOW(), NOW());

INSERT INTO customers (name, phone, points, created_at, updated_at) VALUES
('SEANDY ADRYAN', '+6285179939024', 5, NOW(), NOW());
