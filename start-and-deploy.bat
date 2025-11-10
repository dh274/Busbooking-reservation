@echo off
echo ========================================
echo Bus Reservation System - Auto Deploy
echo ========================================
echo.

REM Check Docker installation
docker --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Docker is not installed
    echo Please install Docker Desktop first
    pause
    exit /b 1
)

echo [INFO] Docker is installed: 
docker --version
echo.

REM Check if Docker Desktop is running
echo [INFO] Checking Docker Desktop status...
docker ps >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Docker Desktop is already running
    goto :deploy
)

echo [INFO] Docker Desktop is not running
echo [INFO] Attempting to start Docker Desktop...
echo.

REM Try to start Docker Desktop
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe" 2>nul
if %ERRORLEVEL% NEQ 0 (
    start "" "%ProgramFiles%\Docker\Docker\Docker Desktop.exe" 2>nul
)

echo [INFO] Waiting for Docker Desktop to start...
echo [INFO] This may take 30-60 seconds...
echo.

REM Wait for Docker to be ready (max 2 minutes)
set /a wait_count=0
:wait_loop
timeout /t 5 /nobreak >nul 2>nul
docker ps >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [OK] Docker Desktop is now running!
    goto :deploy
)
set /a wait_count+=1
if %wait_count% GEQ 24 (
    echo [ERROR] Docker Desktop took too long to start
    echo Please start Docker Desktop manually and try again
    pause
    exit /b 1
)
set /a elapsed=wait_count*5
echo [INFO] Waiting... (%elapsed% seconds elapsed)
goto :wait_loop

:deploy
echo.
echo ========================================
echo Starting Deployment
echo ========================================
echo.

REM Stop and remove existing containers
echo [INFO] Cleaning up existing containers...
docker-compose down >nul 2>nul
docker rm -f bus-reservation-app >nul 2>nul

REM Build and start
echo [INFO] Building Docker image...
echo [INFO] This may take several minutes on first run...
docker-compose up -d --build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Deployment failed!
    echo Please check the error messages above
    pause
    exit /b 1
)

echo.
echo ========================================
echo Deployment Successful!
echo ========================================
echo.
echo Application URL: http://localhost:8082
echo.
echo Useful commands:
echo   View logs:     docker-compose logs -f
echo   Stop app:      docker-compose down
echo   Check status:  docker ps
echo   Restart:       docker-compose restart
echo.
pause





