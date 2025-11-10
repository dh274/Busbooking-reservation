@echo off
echo Compiling Bus Reservation System...

REM Create output directory
if not exist "build" mkdir build
if not exist "build\classes" mkdir build\classes
if not exist "build\lib" mkdir build\lib

REM Download MySQL connector if not exists
if not exist "build\lib\mysql-connector-java-8.0.33.jar" (
    echo Downloading MySQL connector...
    powershell -Command "Invoke-WebRequest -Uri 'https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.33/mysql-connector-java-8.0.33.jar' -OutFile 'build\lib\mysql-connector-java-8.0.33.jar'"
)

REM Compile Java files
echo Compiling Java source files...
javac -cp "build\lib\*" -d build\classes src\*.java

if %ERRORLEVEL% EQU 0 (
    echo Compilation successful!
    echo.
    echo To run the application:
    echo 1. Make sure MySQL is running
    echo 2. Run: java -cp "build\classes;build\lib\*" com.busticket.Main
) else (
    echo Compilation failed!
)

pause














