#!/bin/bash
# BOB Gaming Platform - Debug và Troubleshooting Commands

echo "=== BOB GAMING PLATFORM DEBUG SCRIPT ==="

# 1. Kiểm tra PHP Version và Extensions
echo "1. Checking PHP Configuration..."
php -v
php -m | grep -E "(pdo_mysql|mbstring|openssl|tokenizer|xml|ctype|json|bcmath|gd|zip|curl)"

# 2. Kiểm tra quyền thư mục
echo "2. Checking Directory Permissions..."
ls -la /www/wwwroot/yourdomain.com/storage/
ls -la /www/wwwroot/yourdomain.com/bootstrap/cache/
ls -la /www/wwwroot/yourdomain.com/public/uploads/

# 3. Kiểm tra kết nối Database
echo "3. Testing Database Connection..."
cd /www/wwwroot/yourdomain.com
php artisan tinker --execute="DB::connection()->getPdo(); echo 'Database Connected Successfully';"

# 4. Kiểm tra Laravel Configuration
echo "4. Checking Laravel Configuration..."
php artisan config:show | grep -E "(app|database|cache|session)"

# 5. Kiểm tra Routes
echo "5. Listing Routes..."
php artisan route:list | head -20

# 6. Kiểm tra Storage Link
echo "6. Checking Storage Link..."
ls -la /www/wwwroot/yourdomain.com/public/ | grep storage

# 7. Kiểm tra Log Files
echo "7. Checking Recent Logs..."
tail -20 /www/wwwroot/yourdomain.com/storage/logs/laravel.log

# 8. Kiểm tra Nginx Configuration
echo "8. Testing Nginx Configuration..."
nginx -t

# 9. Kiểm tra PHP-FPM Status
echo "9. Checking PHP-FPM Status..."
systemctl status php74-php-fpm

# 10. Kiểm tra MySQL Status
echo "10. Checking MySQL Status..."
systemctl status mysql

# 11. Clear All Caches
echo "11. Clearing All Caches..."
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan cache:clear

# 12. Optimize Application
echo "12. Optimizing Application..."
php artisan config:cache
php artisan route:cache
php artisan view:cache

# 13. Kiểm tra Disk Space
echo "13. Checking Disk Space..."
df -h

# 14. Kiểm tra Memory Usage
echo "14. Checking Memory Usage..."
free -h

# 15. Kiểm tra Network Connectivity
echo "15. Testing Network Connectivity..."
curl -I https://yourdomain.com

echo "=== DEBUG SCRIPT COMPLETED ==="
