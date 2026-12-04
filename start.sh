#!/usr/bin/env bash
set -e

# Sesuaikan port Apache dengan port dinamis dari Render
sed -i "s/80/${PORT:-7860}/g" /etc/apache2/ports.conf /etc/apache2/sites-available/000-default.conf

# Optimasi cache Laravel & jalankan migrasi tabel otomatis ke Aiven MySQL
php artisan config:cache
php artisan route:cache
php artisan view:cache
php artisan migrate --force

# Jalankan web server Apache
apache2-foreground