# Kopi Pagi Mobile Ordering

Project aplikasi pemesanan kopi bergaya modern dengan Flutter MVC dan backend Laravel API.

Brand dan aset visual dibuat orisinal dengan nama **Kopi Pagi**.

## Struktur

- `kopi_mobile` - aplikasi Flutter 3.41.2 dengan arsitektur MVC.
- `backend` - Laravel API untuk menu, voucher, store, dan order.
- `database/postgresql_schema.sql` - script SQL PostgreSQL manual.
- `docs/DEPLOY_UBUNTU_22_04_5_NGINX.md` - panduan deploy Ubuntu 22.04.5 + Nginx.

## Menjalankan Flutter

```powershell
cd D:\GITHUB\kopi_pickup_app\kopi_mobile
C:\Users\seandy.nugraha\fvm\versions\3.41.2\bin\flutter.bat pub get
C:\Users\seandy.nugraha\fvm\versions\3.41.2\bin\flutter.bat run
```

Jika backend sudah online:

```powershell
C:\Users\seandy.nugraha\fvm\versions\3.41.2\bin\flutter.bat run --dart-define=API_BASE_URL=http://SERVER_IP/api
```

## Menjalankan Backend

Di Ubuntu/server yang sudah memiliki PHP 8.3, Composer, PostgreSQL:

```bash
cd backend
composer install
cp .env.example .env
php8.3 artisan key:generate
php8.3 artisan migrate --seed
php8.3 artisan serve
```

Endpoint utama:

```text
GET /api/mobile/home
GET /api/orders
POST /api/orders
GET /api/orders/{id}
```

Contoh payload `POST /api/orders`:

```json
{
  "customer_name": "SEANDY ADRYAN",
  "customer_phone": "+6285179939024",
  "store_id": 1,
  "need_bag": true,
  "items": [
    {
      "product_id": 3,
      "size": "Large Ice",
      "quantity": 1
    }
  ]
}
```

## DBeaver

Koneksi DBeaver disiapkan memakai SSH tunnel ke database `kopi_pagi`.

```text
Database: kopi_pagi
User: kopi_user
Password: KopiPagi_2026_StrongPass!
```

Gunakan SSH tunnel agar PostgreSQL tetap aman dan tidak dibuka langsung ke publik.
