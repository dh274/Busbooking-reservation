@echo off
echo Bus Reservation System - Docker Deployment
echo.

REM Check if Docker is installed and running
docker --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Docker is not installed or not in PATH
    echo Please install Docker Desktop from https://www.docker.com/products/docker-desktop
    echo After installation, make sure Docker is running
    pause
    exit /b 1
)

REM Check if Docker is running
docker ps >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Docker is not running
    echo Please start Docker Desktop and try again
    pause
    exit /b 1
)

echo Docker is installed and running!
echo.

REM Check if Docker Compose is available
docker-compose --version >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Docker Compose not found, using docker commands instead...
    echo.
    echo Building Docker image...
    docker build -t bus-reservation:1.0.0 .
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to build Docker image
        pause
        exit /b 1
    )
    
    echo.
    echo Starting container...
    docker run -d -p 8082:8082 --name bus-reservation-app bus-reservation:1.0.0
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to start container
        echo If container already exists, try: docker rm bus-reservation-app
        pause
        exit /b 1
    )
    
    echo.
    echo Container started successfully!
    echo Application is available at: http://localhost:8082
    echo.
    echo To view logs: docker logs -f bus-reservation-app
    echo To stop: docker stop bus-reservation-app
    echo To remove: docker rm bus-reservation-app
) else (
    echo Using Docker Compose for deployment...
    echo.
    echo Building and starting containers...
    docker-compose up -d --build
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to start containers
        pause
        exit /b 1
    )
    
    echo.
    echo Containers started successfully!
    echo Application is available at: http://localhost:8082
    echo.
    echo To view logs: docker-compose logs -f
    echo To stop: docker-compose down
)

echo.
pause





