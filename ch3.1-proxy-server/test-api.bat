@echo off
cd /d %~dp0
echo ==========================================
echo Testing API Endpoints
echo ==========================================

echo [1/3] Testing Health Endpoint...
curl -s http://localhost/health
echo.
echo.

echo [2/3] Testing Frontend static serving...
curl -s -I http://localhost | findstr "HTTP/"
echo.

echo [3/3] Testing Backend API (/api/tasks)...
curl -s http://localhost/api/tasks | findstr "id" > nul
if %errorlevel% equ 0 (
    echo [SUCCESS] Backend API is reachable and returning data.
) else (
    echo [WARNING] Backend API might be empty or unreachable. Check logs.
)
echo.

echo ==========================================
echo Test Complete!
echo ==========================================
pause
