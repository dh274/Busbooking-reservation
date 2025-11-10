# Docker Deployment Guide

## Prerequisites
- Docker installed and running
- Docker Compose (optional, for easier deployment)

## Quick Start

### Option 1: Using Docker Batch Script (Windows - Easiest)

1. **Run the batch script:**
   ```batch
   docker-run.bat
   ```
   
   This script will automatically:
   - Check if Docker is installed and running
   - Build the Docker image
   - Start the container
   - Display access information

### Option 2: Using Docker Compose (Recommended)

1. **Build and run:**
   ```bash
   docker-compose up -d
   ```

2. **View logs:**
   ```bash
   docker-compose logs -f
   ```

3. **Stop the application:**
   ```bash
   docker-compose down
   ```

### Option 3: Using Docker Commands

1. **Build the Docker image:**
   ```bash
   docker build -t bus-reservation:1.0.0 .
   ```

2. **Run the container:**
   ```bash
   docker run -d -p 8082:8082 --name bus-reservation-app bus-reservation:1.0.0
   ```

3. **View logs:**
   ```bash
   docker logs -f bus-reservation-app
   ```

4. **Stop the container:**
   ```bash
   docker stop bus-reservation-app
   docker rm bus-reservation-app
   ```

## Access the Application

Once the container is running, access the application at:
- **URL:** http://localhost:8082

## Features

- ✅ Multi-stage build for optimized image size
- ✅ H2 embedded database (no external database needed)
- ✅ Pre-configured with sample routes (Chennai, Madurai, Coimbatore, Trichy, etc.)
- ✅ Runs on port 8082
- ✅ Health check configured for container monitoring
- ✅ Windows batch script for easy deployment

## Troubleshooting

### Check if container is running:
```bash
docker ps
```

### Check container logs:
```bash
docker logs bus-reservation-app
```

### Rebuild after code changes:
```bash
docker-compose down
docker-compose up -d --build
```


