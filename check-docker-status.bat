@echo off
echo ========================================
echo Docker Deployment Status Check
echo ========================================
echo.

REM Check Docker installation
echo [1] Checking Docker installation...
docker --version >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    docker --version
    echo [OK] Docker is installed
) else (
    echo [ERROR] Docker is NOT installed
    echo Please install Docker Desktop from https://www.docker.com/products/docker-desktop
    goto :end
)
echo.

REM Check if Docker Desktop is running
echo [2] Checking if Docker Desktop is running...
docker ps >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Docker Desktop is RUNNING
    echo.
    echo [3] Checking for existing containers...
    docker ps -a --filter "name=bus-reservation" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    echo.
    echo [4] Checking for Docker images...
    docker images bus-reservation --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}"
) else (
    echo [ERROR] Docker Desktop is NOT running
    echo.
    echo To fix this:
    echo 1. Open Docker Desktop from Start Menu
    echo 2. Wait for it to fully start (30-60 seconds)
    echo 3. Look for "Docker Desktop is running" message
    echo 4. Then run: docker-compose up -d --build
)
echo.

:end
echo ========================================
pause





