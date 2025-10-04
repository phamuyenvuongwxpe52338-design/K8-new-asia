# Hướng Dẫn Debug và Troubleshooting - Dự Án K8

## 🚨 Lỗi Phổ Biến và Cách Khắc Phục

### 1. Lỗi Backend (Laravel)

#### 🔴 Lỗi Database Connection
```bash
# Lỗi: SQLSTATE[HY000] [1045] Access denied
# Nguyên nhân: Sai thông tin database

# Kiểm tra:
php artisan config:cache
php artisan config:clear

# Kiểm tra kết nối:
php artisan tinker
>>> DB::connection()->getPdo();
```

#### 🔴 Lỗi Composer Dependencies
```bash
# Lỗi: Class not found
composer dump-autoload
composer install --no-dev --optimize-autoloader

# Xóa cache:
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

#### 🔴 Lỗi File Permissions
```bash
# Windows XAMPP:
# Cấp quyền full cho thư mục storage và bootstrap/cache

# Linux/Mac:
chmod -R 775 storage
chmod -R 775 bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

#### 🔴 Lỗi .env File
```bash
# Kiểm tra .env tồn tại:
ls -la .env

# Generate key mới:
php artisan key:generate

# Kiểm tra config:
php artisan config:show
```

### 2. Lỗi Frontend (Vue.js)

#### 🔴 Lỗi CORS
```javascript
// Thêm vào Backend: config/cors.php
'allowed_origins' => ['http://localhost:8080', 'http://localhost:8081'],
'allowed_methods' => ['*'],
'allowed_headers' => ['*'],

// Hoặc thêm middleware CORS
```

#### 🔴 Lỗi API Connection
```javascript
// Kiểm tra baseURL trong http.js
console.log('Base URL:', baseURL);

// Test API endpoint:
curl -X GET http://localhost/k8-backend/api/test
```

#### 🔴 Lỗi Node Modules
```bash
# Xóa và cài lại:
rm -rf node_modules package-lock.json
npm install

# Hoặc dùng npm cache:
npm cache clean --force
npm install
```

#### 🔴 Lỗi Build Production
```bash
# Kiểm tra memory:
node --max-old-space-size=4096 node_modules/.bin/webpack

# Build với verbose:
npm run build -- --verbose
```

### 3. Lỗi XAMPP

#### 🔴 Apache Không Start
```bash
# Kiểm tra port conflict:
netstat -ano | findstr :80
netstat -ano | findstr :443

# Thay đổi port trong httpd.conf:
Listen 8080
```

#### 🔴 MySQL Không Start
```bash
# Kiểm tra port 3306:
netstat -ano | findstr :3306

# Reset MySQL:
# Dừng service -> Xóa ibdata1 -> Restart
```

#### 🔴 PHP Extensions Missing
```ini
# Trong php.ini, uncomment:
extension=pdo_mysql
extension=mbstring
extension=openssl
extension=fileinfo
extension=gd
```

## 🛠️ Lệnh Debug Hữu Ích

### Laravel Artisan Commands
```bash
# Xem tất cả routes:
php artisan route:list

# Debug database:
php artisan migrate:status
php artisan db:show

# Xem config hiện tại:
php artisan config:show

# Tạo symbolic link cho storage:
php artisan storage:link

# Chạy queue jobs:
php artisan queue:work

# Xem logs realtime:
tail -f storage/logs/laravel.log
```

### Database Debug
```sql
-- Kiểm tra tables:
SHOW TABLES;

-- Kiểm tra user permissions:
SHOW GRANTS FOR 'username'@'localhost';

-- Xem process list:
SHOW PROCESSLIST;

-- Kiểm tra database size:
SELECT 
    table_schema AS 'Database',
    ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS 'Size (MB)'
FROM information_schema.tables 
GROUP BY table_schema;
```

### Frontend Debug
```bash
# Vue devtools:
npm install -g @vue/cli
vue --version

# Kiểm tra dependencies:
npm ls

# Audit security:
npm audit
npm audit fix

# Xem bundle size:
npm run build -- --analyze
```

### Network Debug
```bash
# Test API endpoints:
curl -X GET http://localhost/k8-backend/api/user
curl -X POST -H "Content-Type: application/json" -d '{"test":"data"}' http://localhost/k8-backend/api/test

# Kiểm tra DNS:
nslookup localhost
ping localhost

# Kiểm tra ports:
telnet localhost 80
telnet localhost 3306
```

## 📊 Monitoring và Logging

### Laravel Logs
```bash
# Xem logs:
tail -f storage/logs/laravel.log

# Xem logs với filter:
grep "ERROR" storage/logs/laravel.log
grep "$(date '+%Y-%m-%d')" storage/logs/laravel.log

# Clear logs:
echo "" > storage/logs/laravel.log
```

### Apache Logs
```bash
# Access logs:
tail -f xampp/apache/logs/access.log

# Error logs:
tail -f xampp/apache/logs/error.log

# PHP Error logs:
tail -f xampp/php/logs/php_error_log
```

### MySQL Logs
```bash
# Enable general log trong my.ini:
general_log = 1
general_log_file = mysql_general.log

# Slow query log:
slow_query_log = 1
slow_query_log_file = mysql_slow.log
long_query_time = 2
```

## 🔍 Performance Debugging

### Laravel Performance
```bash
# Enable query logging:
DB::enableQueryLog();
// Your code here
dd(DB::getQueryLog());

# Cache optimization:
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Optimize autoloader:
composer dump-autoload --optimize
```

### Frontend Performance
```javascript
// Vue performance devtools
Vue.config.performance = true;

// Webpack bundle analyzer:
npm install --save-dev webpack-bundle-analyzer
npm run build -- --analyze

// Check bundle size:
npm run build
ls -lh dist/static/js/
```

## 🚀 Production Debugging

### Environment Check
```bash
# Kiểm tra PHP version:
php -v

# Kiểm tra extensions:
php -m

# Kiểm tra composer:
composer --version

# Kiểm tra permissions:
ls -la storage/
ls -la bootstrap/cache/
```

### Security Check
```bash
# Kiểm tra .env không public:
curl http://yourdomain.com/.env

# Kiểm tra debug mode:
grep APP_DEBUG .env

# Kiểm tra file permissions:
find . -type f -perm 777
```

## 📞 Liên Hệ Hỗ Trợ

### Log Files Locations
- Laravel: `storage/logs/laravel.log`
- Apache: `xampp/apache/logs/`
- PHP: `xampp/php/logs/`
- MySQL: `xampp/mysql/data/`

### Useful Tools
- **phpMyAdmin**: Database management
- **Postman**: API testing
- **Vue DevTools**: Frontend debugging
- **Xdebug**: PHP debugging
- **Chrome DevTools**: Browser debugging

### Emergency Commands
```bash
# Reset everything:
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear
composer dump-autoload

# Restart services:
# XAMPP Control Panel -> Stop All -> Start All
```

## 🔧 Lệnh Phổ Biến Theo Tình Huống

### Khởi Động Dự Án Lần Đầu
```bash
# 1. Setup Backend
cd Backend/20000
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan db:seed

# 2. Setup Frontend PC
cd Frontend/k8_pc/k8_pc
npm install
npm run dev

# 3. Setup Frontend Mobile
cd Frontend/k8_wap/k8_wap
npm install
npm run dev
```

### Cập Nhật Code
```bash
# Backend
composer install
php artisan migrate
php artisan cache:clear

# Frontend
npm install
npm run build
```

### Backup và Restore
```bash
# Backup Database
mysqldump -u root -p hjbbhgh > backup_$(date +%Y%m%d).sql

# Restore Database
mysql -u root -p hjbbhgh < backup_20241003.sql

# Backup Files
tar -czf k8_backup_$(date +%Y%m%d).tar.gz Backend/ Frontend/
```
