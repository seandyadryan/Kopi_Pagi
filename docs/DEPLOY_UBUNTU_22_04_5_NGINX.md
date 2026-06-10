# Deploy Kopi Pagi API ke Ubuntu 22.04.5 dengan Nginx

Backend Laravel berada di folder `backend` dan memakai PostgreSQL.

## 1. Install Paket Server

Ubuntu 22.04.5 bawaan umumnya membawa PHP 8.1, sedangkan Laravel skeleton ini butuh PHP 8.3. Gunakan PPA PHP berikut.

```bash
sudo apt update
sudo apt install -y software-properties-common ca-certificates curl unzip git nginx postgresql postgresql-contrib
sudo add-apt-repository -y ppa:ondrej/php
sudo apt update
sudo apt install -y php8.3-fpm php8.3-cli php8.3-pgsql php8.3-mbstring php8.3-xml php8.3-curl php8.3-zip php8.3-bcmath php8.3-tokenizer php8.3-fileinfo
```

Install Composer:

```bash
php8.3 -r "copy('https://getcomposer.org/installer', '/tmp/composer-setup.php');"
sudo php8.3 /tmp/composer-setup.php --install-dir=/usr/local/bin --filename=composer
rm /tmp/composer-setup.php
```

## 2. Database PostgreSQL

```bash
sudo -u postgres psql
CREATE DATABASE kopi_pagi;
CREATE USER kopi_user WITH ENCRYPTED PASSWORD 'KopiPagi_2026_StrongPass!';
GRANT ALL PRIVILEGES ON DATABASE kopi_pagi TO kopi_user;
\q
sudo -u postgres psql -d kopi_pagi
GRANT ALL ON SCHEMA public TO kopi_user;
ALTER SCHEMA public OWNER TO kopi_user;
\q
```

## 3. Aplikasi Laravel

```bash
sudo mkdir -p /var/www/kopi-pagi
sudo chown -R $USER:www-data /var/www/kopi-pagi
git clone <URL_REPOSITORY_ANDA> /var/www/kopi-pagi
cd /var/www/kopi-pagi/backend
composer install --no-dev --optimize-autoloader
cp .env.example .env
php8.3 artisan key:generate
```

Isi `.env`:

```env
APP_ENV=production
APP_DEBUG=false
APP_URL=http://your-domain-or-ip
DB_CONNECTION=pgsql
DB_HOST=127.0.0.1
DB_PORT=5432
DB_DATABASE=kopi_pagi
DB_USERNAME=kopi_user
DB_PASSWORD=KopiPagi_2026_StrongPass!
SESSION_DRIVER=file
CACHE_STORE=file
QUEUE_CONNECTION=sync
```

Jalankan:

```bash
php8.3 artisan migrate --seed --force
php8.3 artisan config:cache
php8.3 artisan route:cache
sudo chown -R www-data:www-data storage bootstrap/cache
```

## 4. Nginx

Buat `/etc/nginx/sites-available/kopi-pagi`:

```nginx
server {
    listen 80;
    listen [::]:80;
    server_name your-domain-or-ip;
    root /var/www/kopi-pagi/backend/public;

    index index.php index.html;
    client_max_body_size 20M;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php8.3-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.(?!well-known).* {
        deny all;
    }
}
```

Aktifkan:

```bash
sudo ln -s /etc/nginx/sites-available/kopi-pagi /etc/nginx/sites-enabled/kopi-pagi
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t
sudo systemctl enable --now nginx php8.3-fpm postgresql
sudo systemctl reload nginx
```

Tes:

```bash
curl http://your-domain-or-ip/api/mobile/home
```

## 5. DBeaver via SSH Tunnel

Gunakan SSH tunnel agar port PostgreSQL tidak perlu dibuka ke internet.

PostgreSQL:

```text
Host: 127.0.0.1
Port: 5432
Database: kopi_pagi
Username: kopi_user
Password: KopiPagi_2026_StrongPass!
```

SSH Tunnel:

```text
Host: 124.158.152.249
Port: 22
Username: nexus
Password: isi password SSH server
Remote host: 127.0.0.1
Remote port: 5432
```
