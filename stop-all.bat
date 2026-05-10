@echo off
REM ========================================
REM Script to Stop ALL Services
REM ========================================

echo ========================================
echo Stopping ALL Services...
echo ========================================
echo.

REM Stop UI Service
echo [1/4] Stopping UI Service...
cd ui\Ui-Microservices
docker-compose -f docker-compose.nginx.yml down
echo.

cd ..\..\user-order\microservice-userservice\userservice

REM Stop User Service
echo [2/4] Stopping USER Service...
docker-compose -f docker-compose.nginx.yml down
echo.

cd ..\orderservice

REM Stop Order Service
echo [3/4] Stopping ORDER Service...
docker-compose -f docker-compose.nginx.yml down
echo.

cd ..\..\produk\obat-obatan\obat-obatan

REM Stop Obat Service
echo [4/4] Stopping OBAT Service...
docker-compose -f docker-compose.nginx.yml down
echo.

echo ========================================
echo All Services Stopped!
echo ========================================
pause
