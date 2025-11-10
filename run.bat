@echo off
echo Bus Reservation System - Starting...
echo.

REM Check for Java
where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java JDK 11 or higher from https://adoptium.net/
    echo After installation, make sure Java is added to your PATH environment variable
    pause
    exit /b 1
)

REM Check for Maven
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Maven not in PATH, checking for local install...
    if exist "C:\Users\hagod\.vscode\extensions\oracle.oracle-java-24.1.2\nbcode\java\maven\bin\mvn.cmd" (
        set MAVEN_HOME=C:\Users\hagod\.vscode\extensions\oracle.oracle-java-24.1.2\nbcode\java\maven
        set "PATH=%MAVEN_HOME%\bin;%PATH%"
    ) else (
        echo ERROR: Maven is not installed
        echo Please install Maven from https://maven.apache.org/download.cgi
        pause
        exit /b 1
    )
)

echo Java and Maven found!
echo.
echo Building and starting the application...
echo This will:
echo 1. Build the project
echo 2. Start embedded Tomcat server on port 3000
echo 3. Open http://localhost:3000 in your browser
echo.
echo NOTE: Make sure MySQL is running and the database is set up!
echo.
echo IMPORTANT: If MySQL is not set up, you need to:
echo 1. Install MySQL from https://dev.mysql.com/downloads/mysql/
echo 2. Start MySQL service
echo 3. Run: mysql -u root -p bus_reservation ^< database_schema.sql
echo 4. Update password in DatabaseConfig.java if needed
echo.
echo Press Ctrl+C to stop the server
echo.

call mvn clean package tomcat7:run

