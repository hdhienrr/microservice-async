#!/bin/bash

# ========================================
# Script to Stop ALL Services
# ========================================

echo "========================================"
echo "Stopping ALL Services..."
echo "========================================"
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd "$SCRIPT_DIR"

# 1. Stop UI Service
echo "[1/4] Stopping UI Service..."
cd ui/Ui-Microservices || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml down
echo ""

# 2. Stop User Service
echo "[2/4] Stopping USER Service..."
cd ../../user-order/microservice-userservice/userservice || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml down
echo ""

# 3. Stop Order Service
echo "[3/4] Stopping ORDER Service..."
cd ../orderservice || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml down
echo ""

# 4. Stop Obat Service
echo "[4/4] Stopping OBAT Service..."
cd ../../../produk/obat-obatan/obat-obatan || { echo "Failed to cd"; exit 1; }
docker-compose -f docker-compose.nginx.yml down
echo ""

echo "========================================"
echo "✅ All Services Stopped!"
echo "========================================"
