# BOB Gaming Platform - Troubleshooting Guide

## 🚨 LỖI THƯỜNG GẶP VÀ CÁCH XỬ LÝ

### 1. Lỗi 500 Internal Server Error

**Nguyên nhân:**
- File .env không đúng cấu hình
- Quyền thư mục không đúng
- PHP extensions thiếu

**Cách khắc phục:**
```bash
# Kiểm tra log lỗi
tail -f /www/wwwroot/yourdomain.com/storage/logs/laravel.log

# Set lại quyền thư mục
chmod -R 755 /www/wwwroot/yourdomain.com/
chmod -R 777 /www/wwwroot/yourdomain.com/storage/
chmod -R 777 /www/wwwroot/yourdomain.com/bootstrap/cache/

# Clear cache
php artisan config:clear
php artisan cache:clear
```

### 2. Lỗi Database Connection

**Nguyên nhân:**
- Thông tin database trong .env sai
- MySQL service không chạy
- User không có quyền truy cập database

**Cách khắc phục:**
```bash
# Kiểm tra MySQL service
systemctl status mysql
systemctl restart mysql

# Test kết nối database
php artisan tinker
DB::connection()->getPdo();

# Kiểm tra user database
mysql -u timibbs_bob -p
SHOW DATABASES;
```

### 3. Lỗi 404 Not Found cho Admin Panel

**Nguyên nhân:**
- Route cache không đúng
- Nginx rewrite rules thiếu

**Cách khắc phục:**
```bash
# Clear route cache
php artisan route:clear
php artisan route:cache

# Kiểm tra routes
php artisan route:list | grep admin

# Restart Nginx
systemctl restart nginx
```

### 4. Lỗi CSS/JS không load

**Nguyên nhân:**
- Storage link chưa tạo
- Quyền thư mục public không đúng

**Cách khắc phục:**
```bash
# Tạo storage link
php artisan storage:link

# Set quyền public
chmod -R 755 /www/wwwroot/yourdomain.com/public/

# Kiểm tra symbolic link
ls -la /www/wwwroot/yourdomain.com/public/ | grep storage
```

### 5. Lỗi Session/Login không hoạt động

**Nguyên nhân:**
- Session driver không đúng
- Database sessions table chưa tạo

**Cách khắc phục:**
```bash
# Chạy migration cho sessions
php artisan migrate

# Clear session cache
php artisan session:table
php artisan migrate

# Restart PHP-FPM
systemctl restart php74-php-fpm
```

## [object Object] TRA HỆ THỐNG

### Kiểm tra tổng quan
```bash
# Chạy script debug tổng hợp
bash debug_commands.sh

# Hoặc chạy từng lệnh:
php -v && php -m
df -h && free -h
systemctl status nginx mysql php74-php-fpm
```

### Kiểm tra Laravel
```bash
cd /www/wwwroot/yourdomain.com

# Kiểm tra cấu hình
php artisan config:show

# Kiểm tra routes
php artisan route:list

# Kiểm tra database
php artisan migrate:status

# Test queue (nếu sử dụng)
php artisan queue:work --once
```

### Kiểm tra Performance
```bash
# Kiểm tra slow queries
mysql -e "SHOW PROCESSLIST;"

# Kiểm tra PHP processes
ps aux | grep php-fpm

# Kiểm tra Nginx connections
ss -tuln | grep :80
ss -tuln | grep :443
```

## 🛠️ LỆNH BẢO TRÌ ĐỊNH KỲ

### Hàng ngày
```bash
# Backup database
mysqldump -u timibbs_bob -p timibbs_bob > backup_$(date +%Y%m%d).sql

# Clear logs cũ
find /www/wwwroot/yourdomain.com/storage/logs/ -name "*.log" -mtime +7 -delete

# Optimize database
mysql -u timibbs_bob -p -e "OPTIMIZE TABLE users, game_records, recharge, withdraws;"
```

### Hàng tuần
```bash
# Update Composer dependencies
composer update --no-dev

# Clear all caches
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan cache:clear

# Rebuild caches
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

## 📊 MONITORING COMMANDS

### Theo dõi logs real-time
```bash
# Laravel logs
tail -f /www/wwwroot/yourdomain.com/storage/logs/laravel.log

# Nginx access logs
tail -f /www/wwwlogs/yourdomain.com.log

# Nginx error logs
tail -f /www/wwwlogs/yourdomain.com.error.log

# MySQL error logs
tail -f /var/log/mysql/error.log
```

### Kiểm tra tài nguyên
```bash
# Top processes
htop

# Disk usage
du -sh /www/wwwroot/yourdomain.com/*

# Network connections
netstat -tulpn | grep :80
netstat -tulpn | grep :443
```

## 🔐 BẢO MẬT

### Hardening Commands
```bash
# Ẩn Nginx version
echo 'server_tokens off;' >> /www/server/nginx/conf/nginx.conf

# Set secure permissions
find /www/wwwroot/yourdomain.com -type f -exec chmod 644 {} \;
find /www/wwwroot/yourdomain.com -type d -exec chmod 755 {} \;
chmod -R 777 /www/wwwroot/yourdomain.com/storage/
chmod -R 777 /www/wwwroot/yourdomain.com/bootstrap/cache/

# Disable dangerous PHP functions
echo 'disable_functions = exec,passthru,shell_exec,system,proc_open,popen' >> /www/server/php/74/etc/php.ini
```

### Backup Scripts
```bash
#!/bin/bash
# Daily backup script
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/www/backup/bob_$DATE"

mkdir -p $BACKUP_DIR

# Backup files
tar -czf $BACKUP_DIR/files.tar.gz /www/wwwroot/yourdomain.com/

# Backup database
mysqldump -u timibbs_bob -p timibbs_bob > $BACKUP_DIR/database.sql

# Keep only 7 days of backups
find /www/backup/ -name "bob_*" -mtime +7 -exec rm -rf {} \;
```
