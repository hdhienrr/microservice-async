# Enterprise Application - Multi-Service dengan Nginx

## 🎯 Pendekatan Arsitektur

Setiap microservice memiliki **nginx proxy sendiri** yang memungkinkan:
- ✅ Setiap service bisa dijalankan **standalone** (tersendiri)
- ✅ Tidak perlu jalankan semua services sekaligus
- ✅ Flexible deployment per service
- ✅ Easy debugging dan testing

## 📁 Struktur Project

```
tugas-apotek-uts/
│
├── produk/obat-obatan/obat-obatan/     # Service 1: Obat API
│   ├── Dockerfile.nginx                # PHP-FPM + Nginx
│   ├── nginx.conf                      # Nginx config
│   ├── docker-compose.nginx.yml        # Standalone docker compose
│   └── .env                            # Environment variables
│
├── user-order/microservice-userservice/
│   ├── orderservice/                   # Service 2: Order API
│   │   ├── apache.conf                 # Apache config
│   │   ├── docker-compose.nginx.yml    # Standalone docker compose
│   │   └── .env
│   │
│   └── userservice/                    # Service 3: User API (Python)
│       ├── Dockerfile.nginx            # Flask + Nginx
│       ├── nginx.conf                  # Nginx config
│       ├── docker-compose.nginx.yml    # Standalone docker compose
│       └── .env
│
└── ui/Ui-Microservices/                # Service 4: Frontend UI
    ├── Dockerfile.nginx                # PHP-FPM + Nginx
    ├── nginx.conf                      # Nginx config
    ├── docker-compose.nginx.yml        # Standalone docker compose
    └── .env
```

## 🚀 Cara Menjalankan Services

### Opsi A: Jalankan Satu Per Satu (Recommended)

#### 1. Obat Service (Port 8000)

```bash
cd produk/obat-obatan/obat-obatan
docker-compose -f docker-compose.nginx.yml up -d --build
```

Akses: `http://localhost:8000`

---

#### 2. Order Service (Port 8001)

```bash
cd user-order/microservice-userservice/orderservice
docker-compose -f docker-compose.nginx.yml up -d --build
```

Akses: `http://localhost:8001`

---

#### 3. User Service (Port 5000)

```bash
cd user-order/microservice-userservice/userservice
docker-compose -f docker-compose.nginx.yml up -d --build
```

Akses: `http://localhost:5000`

---

#### 4. UI Service (Port 8003)

```bash
cd ui/Ui-Microservices
docker-compose -f docker-compose.nginx.yml up -d --build
```

Akses: `http://localhost:8003`

---

### Opsi B: Run Semua Services Sekaligus

Buat file `start-all.sh` (Linux/Mac):

```bash
#!/bin/bash

echo "========================================"
echo "Starting ALL Services..."
echo "========================================"

# 1. Start Obat Service
echo "[1/4] Starting OBAT Service..."
cd produk/obat-obatan/obat-obatan || exit
docker-compose -f docker-compose.nginx.yml up -d --build
echo "✓ Obat Service running on http://localhost:8000"
echo ""

# 2. Start Order Service
echo "[2/4] Starting ORDER Service..."
cd ../../user-order/microservice-userservice/orderservice || exit
docker-compose -f docker-compose.nginx.yml up -d --build
echo "✓ Order Service running on http://localhost:8001"
echo ""

# 3. Start User Service
echo "[3/4] Starting USER Service..."
cd ../../../user-order/microservice-userservice/userservice || exit
docker-compose -f docker-compose.nginx.yml up -d --build
echo "✓ User Service running on http://localhost:5000"
echo ""

# 4. Start UI Service
echo "[4/4] Starting UI Service..."
cd ../../../ui/Ui-Microservices || exit
docker-compose -f docker-compose.nginx.yml up -d --build
echo "✓ UI Service running on http://localhost:8003"
echo ""

echo "========================================"
echo "✅ All Services Started Successfully!"
echo "========================================"
echo ""
echo "Access URLs:"
echo "  🏥 Obat API      : http://localhost:8000"
echo "  📦 Order API     : http://localhost:8001"
echo "  👤 User API      : http://localhost:5000"
echo "  🎨 UI Frontend   : http://localhost:8003"
echo ""
echo "To stop all services, run:"
echo "  ./stop-all.sh"
echo ""
```

Buat file `start-all.ps1` (Windows PowerShell):

```powershell
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting ALL Services..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 1. Start Obat Service
Write-Host "[1/4] Starting OBAT Service..." -ForegroundColor Yellow
Set-Location "produk/obat-obatan/obat-obatan"
docker-compose -f docker-compose.nginx.yml up -d --build
Write-Host "✓ Obat Service running on http://localhost:8000" -ForegroundColor Green
Write-Host ""

# 2. Start Order Service
Write-Host "[2/4] Starting ORDER Service..." -ForegroundColor Yellow
Set-Location "../../user-order/microservice-userservice/orderservice"
docker-compose -f docker-compose.nginx.yml up -d --build
Write-Host "✓ Order Service running on http://localhost:8001" -ForegroundColor Green
Write-Host ""

# 3. Start User Service
Write-Host "[3/4] Starting USER Service..." -ForegroundColor Yellow
Set-Location "../../../user-order/microservice-userservice/userservice"
docker-compose -f docker-compose.nginx.yml up -d --build
Write-Host "✓ User Service running on http://localhost:5000" -ForegroundColor Green
Write-Host ""

# 4. Start UI Service
Write-Host "[4/4] Starting UI Service..." -ForegroundColor Yellow
Set-Location "../../../ui/Ui-Microservices"
docker-compose -f docker-compose.nginx.yml up -d --build
Write-Host "✓ UI Service running on http://localhost:8003" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✅ All Services Started Successfully!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Access URLs:" -ForegroundColor White
Write-Host "  🏥 Obat API      : http://localhost:8000" -ForegroundColor Blue
Write-Host "  📦 Order API     : http://localhost:8001" -ForegroundColor Blue
Write-Host "  👤 User API      : http://localhost:5000" -ForegroundColor Blue
Write-Host "  🎨 UI Frontend   : http://localhost:8003" -ForegroundColor Blue
Write-Host ""
Write-Host "To stop all services, run: .\stop-all.ps1" -ForegroundColor Cyan
```

### Untuk Windows CMD:

```cmd
@echo off
echo ========================================
echo Starting ALL Services...
echo ========================================

cd /d produk\obat-obatan\obat-obatan
docker-compose -f docker-compose.nginx.yml up -d --build
echo [OK] Obat Service - http://localhost:8000

cd ..\..\user-order\microservice-userservice\orderservice
docker-compose -f docker-compose.nginx.yml up -d --build
echo [OK] Order Service - http://localhost:8001

cd ..\..\..\user-order\microservice-userservice\userservice
docker-compose -f docker-compose.nginx.yml up -d --build
echo [OK] User Service - http://localhost:5000

cd ..\..\..\ui\Ui-Microservices
docker-compose -f docker-compose.nginx.yml up -d --build
echo [OK] UI Service - http://localhost:8003

echo.
echo ========================================
echo All Services Started!
echo ========================================
```

---

## 🛑 Menghentikan Services

### Stop Single Service

```bash
# Stop Obat Service
cd produk/obat-obatan/obat-obatan
docker-compose -f docker-compose.nginx.yml down

# Stop Order Service
cd user-order/microservice-userservice/orderservice
docker-compose -f docker-compose.nginx.yml down
```

dan seterusnya...

### Stop All Services (Script)

Buat `stop-all.sh`:

```bash
#!/bin/bash

echo "Stopping all services..."

# Stop UI Service
cd ui/Ui-Microservices && docker-compose -f docker-compose.nginx.yml down

# Stop User Service
cd ../../user-order/microservice-userservice/userservice && docker-compose -f docker-compose.nginx.yml down

# Stop Order Service
cd ../orderservice && docker-compose -f docker-compose.nginx.yml down

# Stop Obat Service
cd ../../../produk/obat-obatan/obat-obatan && docker-compose -f docker-compose.nginx.yml down

echo "All services stopped!"
```

Buat `stop-all.ps1`:

```powershell
Write-Host "Stopping all services..." -ForegroundColor Yellow

cd ui/Ui-Microservices
docker-compose -f docker-compose.nginx.yml down

cd ../../../user-order/microservice-userservice/userservice
docker-compose -f docker-compose.nginx.yml down

cd ../orderservice
docker-compose -f docker-compose.nginx.yml down

cd ../../../produk/obat-obatan/obat-obatan
docker-compose -f docker-compose.nginx.yml down

Write-Host "All services stopped!" -ForegroundColor Green
```

---

## 🔍 Monitoring & Debugging

### Check Running Containers

```bash
docker ps
```

### View Logs - Single Service

```bash
cd produk/obat-obatan/obat-obatan
docker-compose -f docker-compose.nginx.yml logs -f
```

### View Logs - Specific Container

```bash
# See nginx logs
docker logs obat-nginx

# See PHP-FPM logs
docker logs obat-php

# See database logs
docker logs obat-db
```

### Access Container Shell

```bash
# Masuk ke container PHP
docker exec -it obat-php sh

# Jalankan artisan command
docker exec -it obat-php php artisan tinker
```

---

## 🌐 Endpoint Summary

| Service | URL | Technology | Database |
|---------|-----|------------|----------|
| **Obat** | `http://localhost:8000` | Laravel + Nginx | MySQL (3307) |
| **Order** | `http://localhost:8001` | Laravel + Apache | SQLite |
| **User** | `http://localhost:5000` | Flask + Nginx | MySQL (3309) |
| **UI** | `http://localhost:8003` | Laravel + Nginx | MySQL (3308) |

---

## 💡 Tips

1. **Build lagi setelah edit code:**
   ```bash
   docker-compose -f docker-compose.nginx.yml build --no-cache
   docker-compose -f docker-compose.nginx.yml up -d
   ```

2. **Restart hanya satu service:**
   ```bash
   docker-compose -f docker-compose.nginx.yml restart
   ```

3. **Clean everything (hati-hati!):**
   ```bash
   docker-compose -f docker-compose.nginx.yml down -v
   # Ini akan HAPUS semua data database!
   ```

4. **Check port availability:**
   ```bash
   # Linux/Mac
   lsof -i :8000
   
   # Windows
   netstat -ano | findstr :8000
   ```

---

## 📝 Default Database Credentials

| Service | Host | Port | Database | User | Password |
|---------|------|------|----------|------|----------|
| Obat | localhost | 3307 | obat-obatan | laravel | secret |
| User | localhost | 3309 | userservice | root | root |
| UI | localhost | 3308 | laravel | laravel | secret |

---

**Happy Coding! 🚀**
