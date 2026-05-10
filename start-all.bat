@echo off
REM ========================================
REM Script to Start ALL Services
REM ========================================

echo ========================================
echo Starting ALL Services...
echo ========================================
echo.

REM 1. Start Obat Service
echo [1/4] Starting OBAT Service...
cd produk\obat-obatan\obat-obatan
docker-compose -f docker-compose.nginx.yml up -d --build
if %ERRORLEVEL% EQU 0 (
    echo [OK] Obat Service running on http://localhost:8000
) else (
    echo [ERROR] Failed to start OBAT Service
)
echo.

cd ..\..\user-order\microservice-userservice\orderservice

REM 2. Start Order Service
echo [2/4] Starting ORDER Service...
docker-compose -f docker-compose.nginx.yml up -d --build
if %ERRORLEVEL% EQU 0 (
    echo [OK] Order Service running on http://localhost:8001
) else (
    echo [ERROR] Failed to start ORDER Service
)
echo.

cd ..\..\userservice

REM 3. Start User Service
echo [3/4] Starting USER Service...
docker-compose -f docker-compose.nginx.yml up -d --build
if %ERRORLEVEL% EQU 0 (
    echo [OK] User Service running on http://localhost:5000
) else (
    echo [ERROR] Failed to start USER Service
)
echo.

cd ..\..\..\ui\Ui-Microservices

REM 4. Start UI Service
echo [4/4] Starting UI Service...
docker-compose -f docker-compose.nginx.yml up -d --build
if %ERRORLEVEL% EQU 0 (
    echo [OK] UI Service running on http://localhost:8003
) else (
    echo [ERROR] Failed to start UI Service
)
echo.

echo ========================================
echo All Services Started!
echo ========================================
echo.
echo Access URLs:
echo   - Obat API      : http://localhost:8000
echo   - Order API     : http://localhost:8001
echo   - User API      : http://localhost:5000
echo   - UI Frontend   : http://localhost:8003
echo.
pause
