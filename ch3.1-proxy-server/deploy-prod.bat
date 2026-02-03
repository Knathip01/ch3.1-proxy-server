@echo off
cd /d %~dp0
echo ==========================================
echo PRODUCTION DEPLOYMENT
echo ==========================================
echo WARNING: This will deploy with production limits and configs.
pause

echo [1/3] Stopping existing containers...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml down

echo [2/3] Building application...
call build.bat

echo [3/3] Starting containers in production mode...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d

echo ==========================================
echo Production Deployment Complete!
echo ==========================================
call status.bat
