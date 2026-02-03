@echo off
cd /d %~dp0
echo ==========================================
echo Building Application
echo ==========================================

echo [1/2] Building Frontend...
cd frontend
call npm install
call npm run build
if %errorlevel% neq 0 (
    echo Frontend build failed!
    exit /b %errorlevel%
)
cd ..

echo [2/2] Building Docker Images...
docker-compose build
if %errorlevel% neq 0 (
    echo Docker build failed!
    exit /b %errorlevel%
)

echo ==========================================
echo Build Completed Successfully!
echo ==========================================
