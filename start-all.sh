#!/bin/bash

# ========================================
# Script to Start ALL Services
# ========================================

echo "========================================"
echo "Starting ALL Services..."
echo "========================================"
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd "$SCRIPT_DIR"

# 1. Start Obat Service
echo "[1/4] Starting OBAT Service..."
cd produk/obat-obatan/obat-obatan || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml up -d --build
if [ $? -eq 0 ]; then
    echo "✓ Obat Service running on http://localhost:8000"
else
    echo "✗ Failed to start OBAT Service"
    exit 1
fi
echo ""

# 2. Start Order Service
echo "[2/4] Starting ORDER Service..."
cd ../../user-order/microservice-userservice/orderservice || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml up -d --build
if [ $? -eq 0 ]; then
    echo "✓ Order Service running on http://localhost:8001"
else
    echo "✗ Failed to start ORDER Service"
    exit 1
fi
echo ""

# 3. Start User Service
echo "[3/4] Starting USER Service..."
cd ../../../user-order/microservice-userservice/userservice || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml up -d --build
if [ $? -eq 0 ]; then
    echo "✓ User Service running on http://localhost:5000"
else
    echo "✗ Failed to start USER Service"
    exit 1
fi
echo ""

# 4. Start UI Service
echo "[4/4] Starting UI Service..."
cd ../../../ui/Ui-Microservices || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml up -d --build
if [ $? -eq 0 ]; then
    echo "✓ UI Service running on http://localhost:8003"
else
    echo "✗ Failed to start UI Service"
    exit 1
fi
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
