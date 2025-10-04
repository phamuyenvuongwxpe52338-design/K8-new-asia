# Tài Liệu Hướng Dẫn Hoàn Chỉnh - Dự Án K8

## 📋 Tổng Quan Hệ Thống

### Kiến Trúc Dự Án
Dự án K8 là một hệ thống web full-stack với kiến trúc tách biệt frontend-backend:

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend PC   │    │ Frontend Mobile │    │    Backend      │
│   (Vue.js)      │────│   (Vue.js)      │────│   (Laravel)     │
│   Port: 8080    │    │   Port: 8081    │    │   XAMPP/Apache  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
                                                        │
                                               ┌─────────────────┐
                                               │     MySQL       │
                                               │   Database      │
                                               └─────────────────┘
```

### Thông Tin Cấu Hình Chính
- **Backend**: Laravel 6.0 + Dcat Admin
- **Frontend PC**: Vue.js 2.5 + Element UI
- **Frontend Mobile**: Vue.js 2.5 + Vant UI
- **Database**: MySQL 5.6-5.7
- **Admin Panel**: `/leyu666` (admin/123456)

## 🗂️ Cấu Trúc Thư Mục Chi Tiết

```
K8/
├── Backend/20000/                 # Laravel Backend
│   ├── app/
│   │   ├── Admin/                # Dcat Admin Controllers
│   │   ├── Http/Controllers/     # API Controllers
│   │   ├── Models/               # Eloquent Models
│   │   └── Services/             # Business Logic
│   ├── config/
│   │   ├── database.php          # DB Configuration
│   │   ├── admin.php             # Admin Panel Config
│   │   └── app.php               # App Configuration
│   ├── public/                   # Web Root
│   │   ├── index.php             # Entry Point
│   │   └── admin/                # Admin Assets
│   ├── routes/
│   │   ├── web.php               # Web Routes
│   │   ├── api.php               # API Routes
│   │   └── api2.php              # Additional APIs
│   ├── .env                      # Environment Config
│   └── composer.json             # PHP Dependencies
│
├── Frontend/k8_pc/k8_pc/         # PC Frontend
│   ├── src/
│   │   ├── components/           # Vue Components
│   │   ├── http/
│   │   │   ├── http.js           # API Configuration
│   │   │   └── api.js            # API Endpoints
│   │   ├── router/               # Vue Router
│   │   └── store/                # Vuex Store
│   ├── config/
│   │   └── index.js              # Build Configuration
│   └── package.json              # Node Dependencies
│
├── Frontend/k8_wap/k8_wap/       # Mobile Frontend
│   ├── src/
│   │   ├── components/           # Vue Components
│   │   ├── http/
│   │   │   └── http.js           # API Configuration
│   │   └── router/               # Vue Router
│   └── package.json              # Node Dependencies
│
├── Database/
│   ├── hjbbhgh.sql               # Main Database
│   └── hjbbhgh_*.sql.zip         # Backup Files
│
└── 搭建说明.txt                   # Original Setup Guide
```

## ⚙️ Cấu Hình Môi Trường

### Backend Environment (.env)
```env
# Application
APP_NAME=K8System
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost/k8-backend

# Database
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=hjbbhgh
DB_USERNAME=root
DB_PASSWORD=

# Admin Panel
ADMIN_ROUTE_PREFIX=leyu666
ADMIN_HTTPS=false

# Frontend URLs
PC_URL=http://localhost:8080
WAP_URL=http://localhost:8081
AGENT_URL=http://localhost/k8-backend/agent
```

### Frontend API Configuration
**PC Frontend** (`src/http/http.js`):
```javascript
let baseURL = 'http://localhost/k8-backend'
```

**Mobile Frontend** (`src/http/http.js`):
```javascript
let baseURL = 'http://localhost/k8-backend'
```

## 🚀 Quy Trình Cài Đặt Nhanh

### 1. Chuẩn Bị Môi Trường
```bash
# Cài đặt XAMPP (PHP 7.2+)
# Cài đặt Node.js (6.0+)
# Cài đặt Composer
```

### 2. Setup Database
```sql
-- Tạo database trong phpMyAdmin
CREATE DATABASE hjbbhgh;
-- Import file Database/hjbbhgh.sql
```

### 3. Setup Backend
```bash
cd Backend/20000
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
```

### 4. Setup Frontend
```bash
# PC Frontend
cd Frontend/k8_pc/k8_pc
npm install
npm run dev

# Mobile Frontend  
cd Frontend/k8_wap/k8_wap
npm install
npm run dev
```

## 🔗 URL Truy Cập

### Development URLs
- **Backend API**: `http://localhost/k8-backend`
- **Admin Panel**: `http://localhost/k8-backend/leyu666`
- **PC Frontend**: `http://localhost:8080`
- **Mobile Frontend**: `http://localhost:8081`
- **phpMyAdmin**: `http://localhost/phpmyadmin`

### Production URLs (Cần cấu hình)
- **Main Domain**: `https://k8.baidu.com`
- **PC Domain**: `https://k8-pc.baidu.com`
- **Mobile Domain**: `https://k8-h5.baidu.com`
- **Agent Domain**: `https://k8-agent.baidu.com`

## 🛠️ Lệnh Thường Dùng

### Laravel Commands
```bash
# Cache management
php artisan cache:clear
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Database
php artisan migrate
php artisan db:seed
php artisan migrate:fresh --seed

# Development
php artisan serve
php artisan tinker
php artisan route:list
```

### Frontend Commands
```bash
# Development
npm run dev
npm start

# Production build
npm run build

# Dependencies
npm install
npm update
npm audit fix
```

### XAMPP Management
```bash
# Start services
# XAMPP Control Panel -> Start Apache & MySQL

# Restart services
# Stop All -> Start All

# Check ports
netstat -ano | findstr :80
netstat -ano | findstr :3306
```

## 🚨 Troubleshooting Nhanh

### Lỗi Thường Gặp
1. **Database Connection Failed**
   ```bash
   php artisan config:clear
   # Kiểm tra .env database settings
   ```

2. **CORS Error**
   ```javascript
   // Cập nhật baseURL trong http.js
   let baseURL = 'http://localhost/k8-backend'
   ```

3. **Permission Denied**
   ```bash
   # Cấp quyền cho storage
   chmod -R 775 storage bootstrap/cache
   ```

4. **Port Conflict**
   ```bash
   # Thay đổi port trong XAMPP
   # httpd.conf: Listen 8080
   ```

### Debug Commands
```bash
# Check Laravel status
php artisan --version
php artisan config:show

# Check database connection
php artisan tinker
>>> DB::connection()->getPdo();

# View logs
tail -f storage/logs/laravel.log
```

## 📚 Tài Liệu Tham Khảo

- **Laravel 6.0**: https://laravel.com/docs/6.x
- **Vue.js 2**: https://v2.vuejs.org/
- **Dcat Admin**: https://dcatadmin.com/
- **Element UI**: https://element.eleme.io/
- **Vant UI**: https://vant-contrib.gitee.io/vant/v2/

## 🆘 Hỗ Trợ

### Log Files
- Laravel: `storage/logs/laravel.log`
- Apache: `xampp/apache/logs/error.log`
- PHP: `xampp/php/logs/php_error_log`

### Backup Commands
```bash
# Database backup
mysqldump -u root -p hjbbhgh > backup_$(date +%Y%m%d).sql

# Files backup
tar -czf k8_backup_$(date +%Y%m%d).tar.gz Backend/ Frontend/
```

## 🔐 Bảo Mật Production

### Checklist Bảo Mật
- [ ] Thay đổi admin credentials mặc định
- [ ] Cập nhật APP_KEY trong .env
- [ ] Tắt APP_DEBUG trong production
- [ ] Cấu hình HTTPS
- [ ] Backup định kỳ
- [ ] Cập nhật dependencies thường xuyên

### Performance Optimization
```bash
# Laravel optimization
php artisan config:cache
php artisan route:cache
php artisan view:cache
composer dump-autoload --optimize

# Frontend optimization
npm run build
# Sử dụng CDN cho static assets
```
