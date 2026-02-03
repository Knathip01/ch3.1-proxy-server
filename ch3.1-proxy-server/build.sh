#!/bin/bash
cd "$(dirname "$0")"
set -e

echo "=========================================="
echo "Building Application"
echo "=========================================="

echo "[1/2] Building Frontend..."
cd frontend
npm install
npm run build
cd ..

echo "[2/2] Building Docker Images..."
docker-compose build

echo "=========================================="
echo "Build Completed Successfully!"
echo "=========================================="
