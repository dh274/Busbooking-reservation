# Bus Reservation System - Setup and Run Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Bus Reservation System - Setup Check" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check for Java
Write-Host "Checking for Java JDK..." -ForegroundColor Yellow
$javaInstalled = $false
try {
    $javaVersion = java -version 2>&1 | Select-Object -First 1
    if ($javaVersion -like "*version*") {
        Write-Host "✓ Java found: $javaVersion" -ForegroundColor Green
        $javaInstalled = $true
    }
} catch {
    Write-Host "✗ Java is not installed or not in PATH" -ForegroundColor Red
}

# Check for Maven
Write-Host "Checking for Maven..." -ForegroundColor Yellow
$mavenInstalled = $false
try {
    $mavenVersion = mvn -version 2>&1 | Select-Object -First 1
    if ($mavenVersion -like "*Apache Maven*") {
        Write-Host "✓ Maven found: $mavenVersion" -ForegroundColor Green
        $mavenInstalled = $true
    }
} catch {
    Write-Host "✗ Maven is not installed or not in PATH" -ForegroundColor Red
}

Write-Host ""

# If both are installed, try to run
if ($javaInstalled -and $mavenInstalled) {
    Write-Host "All prerequisites found! Starting application..." -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: Make sure MySQL is running and database is set up!" -ForegroundColor Yellow
    Write-Host "The application will be available at: http://localhost:8080" -ForegroundColor Cyan
    Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
    Write-Host ""
    
    mvn clean package tomcat7:run
} else {
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "Prerequisites Missing!" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    
    if (-not $javaInstalled) {
        Write-Host "Java JDK 11+ is required." -ForegroundColor Yellow
        Write-Host "Download from: https://adoptium.net/" -ForegroundColor Cyan
        Write-Host "  - Choose JDK 11 or higher"
        Write-Host "  - After installation, add Java to your PATH"
        Write-Host ""
    }
    
    if (-not $mavenInstalled) {
        Write-Host "Maven 3.6+ is required." -ForegroundColor Yellow
        Write-Host "Download from: https://maven.apache.org/download.cgi" -ForegroundColor Cyan
        Write-Host "  - Download and extract Maven"
        Write-Host "  - Add Maven bin folder to PATH"
        Write-Host "  - Set MAVEN_HOME environment variable"
        Write-Host ""
    }
    
    Write-Host "After installing the prerequisites:" -ForegroundColor Yellow
    Write-Host "  1. Restart your terminal/PowerShell"
    Write-Host "  2. Run this script again: .\setup-and-run.ps1" -ForegroundColor Cyan
    Write-Host "  3. Or run: mvn clean package tomcat7:run" -ForegroundColor Cyan
    Write-Host ""
    
    # Ask if user wants to open download pages
    $response = Read-Host "Would you like to open the download pages now? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        if (-not $javaInstalled) {
            Start-Process "https://adoptium.net/"
        }
        if (-not $mavenInstalled) {
            Start-Process "https://maven.apache.org/download.cgi"
        }
    }
}










