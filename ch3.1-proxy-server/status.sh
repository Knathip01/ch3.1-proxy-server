#!/bin/bash
cd "$(dirname "$0")"

echo "=========================================="
echo "Application Status"
echo "=========================================="

echo "[1/3] Docker Containers:"
docker-compose ps

echo ""
echo "[2/3] Nginx Configuration Test:"
docker-compose exec nginx-proxy nginx -t

echo ""
echo "[3/3] Service Health Checks:"
echo "Nginx (Port 80):"
curl -s -I http://localhost | grep "HTTP/"
echo ""
echo "Backend Health Endpoint:"
curl -s http://localhost/health
echo ""

echo "[4/3] Recent Logs:"
docker-compose logs --tail=20
echo ""

echo "=========================================="
echo "Status Check Complete!"
echo "=========================================="
