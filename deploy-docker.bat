@echo off
echo Bus Reservation System - Docker Deployment
echo.

REM Check if Docker is installed
docker --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Docker is not installed
    echo Please install Docker Desktop from https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Waiting for Docker Desktop to be ready...
echo This may take 30-60 seconds...
echo.

REM Wait for Docker to be ready (max 60 seconds)
set /a count=0
:wait_loop
docker ps >nul 2>nul
if %ERRORLEVEL% EQU 0 goto docker_ready
set /a count+=1
if %count% GEQ 12 (
    echo ERROR: Docker Desktop is taking too long to start
    echo Please ensure Docker Desktop is running and try again
    pause
    exit /b 1
)
echo Waiting for Docker... (%count%0 seconds)
timeout /t 5 /nobreak >nul
goto wait_loop

:docker_ready
echo Docker is ready!
echo.

REM Check if container already exists
docker ps -a --filter "name=bus-reservation" --format "{{.Names}}" | findstr /C:"bus-reservation" >nul
if %ERRORLEVEL% EQU 0 (
    echo Found existing container. Removing it...
    docker-compose down >nul 2>nul
    docker rm -f bus-reservation-app >nul 2>nul
)

echo Building and starting the application...
echo This may take a few minutes on first run...
echo.

docker-compose up -d --build

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Deployment failed
    echo Please check the error messages above
    pause
    exit /b 1
)

echo.
echo ========================================
echo Deployment Successful!
echo ========================================
echo.
echo Application is running at: http://localhost:8082
echo.
echo Useful commands:
echo   View logs:     docker-compose logs -f
echo   Stop app:      docker-compose down
echo   Check status:  docker ps
echo.
pause





