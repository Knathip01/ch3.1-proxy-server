@echo off
cd /d %~dp0
echo ==========================================
echo Deploying Application (Local/Dev)
echo ==========================================

echo [1/3] Stopping existing containers...
docker-compose down

echo [2/3] Building application...
call build.bat
if %errorlevel% neq 0 (
    echo Deployment failed at build step!
    exit /b %errorlevel%
)

echo [3/3] Starting containers...
docker-compose up -d

echo ==========================================
echo Deployment Complete!
echo Access application at: http://localhost
echo ==========================================
call status.bat
