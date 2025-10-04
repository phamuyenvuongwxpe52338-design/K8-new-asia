# Hướng Dẫn Phát Triển Dự Án K8 với XAMPP

## 📋 Tổng Quan Dự Án

Dự án K8 là một hệ thống web hoàn chỉnh bao gồm:
- **Backend**: Laravel 6.0 với Dcat Admin
- **Frontend PC**: Vue.js 2.5 với Element UI
- **Frontend Mobile**: Vue.js 2.5 với Vant UI
- **Database**: MySQL 5.6-5.7

## 🔧 Yêu Cầu Hệ Thống

### XAMPP Requirements:
- **PHP**: 7.2 hoặc cao hơn
- **MySQL**: 5.6-5.7
- **Apache**: 2.4+
- **Node.js**: 6.0+ (cho frontend)
- **Composer**: Latest version

## 📁 Cấu Trúc Dự Án

```
K8/
├── Backend/20000/          # Laravel Backend
│   ├── app/               # Application logic
│   ├── config/            # Configuration files
│   ├── database/          # Migrations & seeds
│   ├── public/            # Web root
│   └── .env              # Environment config
├── Frontend/
│   ├── k8_pc/k8_pc/      # PC Frontend (Vue.js)
│   └── k8_wap/k8_wap/    # Mobile Frontend (Vue.js)
├── Database/             # SQL files
└── 搭建说明.txt          # Setup instructions
```

## 🚀 Cài Đặt XAMPP

### 1. Tải và Cài Đặt XAMPP
```bash
# Tải XAMPP từ https://www.apachefriends.org/
# Chọn phiên bản PHP 7.2+
```

### 2. Cấu Hình PHP
Chỉnh sửa `xampp/php/php.ini`:
```ini
extension=pdo_mysql
extension=mbstring
extension=openssl
extension=tokenizer
extension=xml
extension=ctype
extension=json
extension=bcmath
memory_limit = 256M
upload_max_filesize = 64M
post_max_size = 64M
```

### 3. Khởi Động Services
```bash
# Khởi động Apache và MySQL từ XAMPP Control Panel
```

## 💾 Thiết Lập Database

### 1. Import Database
```sql
-- Truy cập phpMyAdmin: http://localhost/phpmyadmin
-- Tạo database mới: hjbbhgh
-- Import file: Database/hjbbhgh.sql
```

### 2. Cấu Hình Database Connection
Chỉnh sửa `Backend/20000/.env`:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=hjbbhgh
DB_USERNAME=root
DB_PASSWORD=
```

## 🔧 Thiết Lập Backend (Laravel)

### 1. Di Chuyển Project
```bash
# Copy Backend/20000 vào xampp/htdocs/k8-backend
cp -r Backend/20000 C:/xampp/htdocs/k8-backend
```

### 2. Cài Đặt Dependencies
```bash
cd C:/xampp/htdocs/k8-backend
composer install
```

### 3. Cấu Hình Environment
```bash
# Copy .env.example to .env nếu chưa có
cp .env.example .env

# Generate application key
php artisan key:generate
```

### 4. Chạy Migrations
```bash
php artisan migrate
php artisan db:seed
```

### 5. Cấu Hình Virtual Host (Tùy chọn)
Chỉnh sửa `xampp/apache/conf/extra/httpd-vhosts.conf`:
```apache
<VirtualHost *:80>
    DocumentRoot "C:/xampp/htdocs/k8-backend/public"
    ServerName k8-backend.local
    <Directory "C:/xampp/htdocs/k8-backend/public">
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
```

## 🎨 Thiết Lập Frontend

### 1. Cài Đặt Node.js
```bash
# Tải Node.js từ https://nodejs.org/
# Chọn phiên bản LTS
```

### 2. Setup PC Frontend
```bash
cd Frontend/k8_pc/k8_pc
npm install
```

Chỉnh sửa `src/http/http.js`:
```javascript
let baseURL = 'http://localhost/k8-backend'
// hoặc 'http://k8-backend.local' nếu dùng virtual host
```

### 3. Setup Mobile Frontend
```bash
cd Frontend/k8_wap/k8_wap
npm install
```

Chỉnh sửa `src/http/http.js`:
```javascript
let baseURL = 'http://localhost/k8-backend'
```

## 🏃‍♂️ Chạy Dự Án

### 1. Backend
```bash
# Truy cập: http://localhost/k8-backend
# Admin panel: http://localhost/k8-backend/leyu666
# Username: admin
# Password: 123456
```

### 2. Frontend Development
```bash
# PC Frontend
cd Frontend/k8_pc/k8_pc
npm run dev
# Truy cập: http://localhost:8080

# Mobile Frontend
cd Frontend/k8_wap/k8_wap
npm run dev
# Truy cập: http://localhost:8081
```

### 3. Production Build
```bash
# Build PC
cd Frontend/k8_pc/k8_pc
npm run build

# Build Mobile
cd Frontend/k8_wap/k8_wap
npm run build
```

## ⚙️ Cấu Hình Quan Trọng

### Backend Configuration (.env)
```env
APP_NAME=K8System
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost/k8-backend/20000

# Admin route prefix
ADMIN_ROUTE_PREFIX=leyu666
ADMIN_HTTPS=false

# URLs for different frontends
PC_URL=http://localhost:8080
WAP_URL=http://localhost:8081
AGENT_URL=http://localhost/k8-backend/20000/agent
```

### Frontend API Configuration
Cả hai frontend đều cần cập nhật baseURL trong:
- `src/http/http.js`
- `config/index.js` (nếu có)

## 📝 Ghi Chú Quan Trọng

1. **Root Directory**: Backend sử dụng `public` làm document root
2. **Rewrite Rules**: Cần cấu hình Laravel rewrite rules
3. **CORS**: Có thể cần cấu hình CORS cho API calls
4. **SSL**: Trong production, cần cấu hình SSL certificates
5. **File Permissions**: Đảm bảo `storage` và `bootstrap/cache` có quyền write

## 🔒 Bảo Mật

- Thay đổi default admin credentials
- Cập nhật APP_KEY trong .env
- Cấu hình firewall cho production
- Sử dụng HTTPS trong production
- Regular backup database

## 📚 Tài Liệu Tham Khảo

- [Laravel 6.0 Documentation](https://laravel.com/docs/6.x)
- [Vue.js 2 Guide](https://v2.vuejs.org/v2/guide/)
- [Dcat Admin Documentation](https://dcatadmin.com/)
- [Element UI Documentation](https://element.eleme.io/)
- [Vant UI Documentation](https://vant-contrib.gitee.io/vant/v2/)
