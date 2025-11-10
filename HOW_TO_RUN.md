# How to Run the Bus Reservation System

## Quick Start Guide

### Prerequisites Check

First, check if you have the required software installed:

**Open PowerShell and run:**
```powershell
java -version
mvn -version
```

If these commands work, you're ready! If not, see the installation section below.

---

## Method 1: Using Maven (Recommended)

### Step 1: Make sure MySQL is running and database is set up

1. Open MySQL command line or MySQL Workbench
2. Create the database:
   ```sql
   CREATE DATABASE bus_reservation;
   ```
3. Run the SQL script:
   ```powershell
   mysql -u root -p bus_reservation < database_schema.sql
   ```

### Step 2: Update Database Credentials (if needed)

Edit `src/main/java/com/busticket/config/DatabaseConfig.java`:
- Change `USERNAME` if your MySQL user is not "root"
- Change `PASSWORD` to your MySQL password

### Step 3: Build and Run

**In PowerShell, navigate to the project directory and run:**
```powershell
mvn clean package tomcat7:run
```

**Or use the batch file:**
```powershell
.\run.bat
```

### Step 4: Access the Application

Open your browser and go to:
```
http://localhost:8080
```

**Press `Ctrl+C` in the terminal to stop the server.**

---

## Method 2: Manual Deployment to Tomcat

### Step 1: Build the WAR file
```powershell
mvn clean package
```

### Step 2: Deploy to Tomcat
Copy the generated WAR file to Tomcat's webapps folder:
```powershell
Copy-Item target\bus-reservation-system-1.0.0.war C:\apache-tomcat-9.0.xx\webapps\
```

### Step 3: Start Tomcat
```powershell
cd C:\apache-tomcat-9.0.xx\bin
.\startup.bat
```

### Step 4: Access the Application
```
http://localhost:8080/bus-reservation-system-1.0.0/
```

---

## Installing Prerequisites

### Install Java JDK 11+

1. Download from [https://adoptium.net/](https://adoptium.net/)
2. Choose "JDK 11" or higher for Windows
3. Run the installer
4. **Add Java to PATH:**
   - Open "Environment Variables" in Windows
   - Add `C:\Program Files\Eclipse Adoptium\jdk-11.x.x-hotspot\bin` to PATH (adjust path based on your installation)
   - Or add `JAVA_HOME` variable pointing to JDK installation directory

**Verify:**
```powershell
java -version
javac -version
```

### Install Maven

1. Download from [https://maven.apache.org/download.cgi](https://maven.apache.org/download.cgi)
2. Extract to a folder (e.g., `C:\apache-maven-3.9.5`)
3. **Add Maven to PATH:**
   - Add `C:\apache-maven-3.9.5\bin` to PATH
   - Create `MAVEN_HOME` variable pointing to `C:\apache-maven-3.9.5`

**Verify:**
```powershell
mvn -version
```

### Install MySQL

1. Download from [https://dev.mysql.com/downloads/mysql/](https://dev.mysql.com/downloads/mysql/)
2. Install MySQL Server
3. Remember the root password
4. Start MySQL service

---

## Troubleshooting

### "java is not recognized"
- Java is not installed or not in PATH
- Solution: Install JDK and add to PATH (see above)

### "mvn is not recognized"
- Maven is not installed or not in PATH
- Solution: Install Maven and add to PATH (see above)

### Database Connection Error
- MySQL is not running
- Wrong credentials in `DatabaseConfig.java`
- Database doesn't exist
- Solution: 
  1. Start MySQL service
  2. Check credentials in `DatabaseConfig.java`
  3. Run: `mysql -u root -p bus_reservation < database_schema.sql`

### Port 8080 already in use
- Another application is using port 8080
- Solution: 
  - Stop the other application, OR
  - Change port in `pom.xml` (search for `<port>8080</port>`)

### 404 Error on servlets
- Check if Tomcat is running properly
- Verify servlet annotations are being scanned (metadata-complete should be "false" in web.xml)
- Check browser console for errors

---

## PowerShell Commands Reference

**Navigate to project directory:**
```powershell
cd C:\Users\hagod\Desktop\oopsmini
```

**Build project:**
```powershell
mvn clean package
```

**Run with embedded Tomcat:**
```powershell
mvn clean package tomcat7:run
```

**Stop server:**
Press `Ctrl+C` in the terminal

---

## Quick Run Script

If you have Java and Maven installed, just double-click `run.bat` or run:
```powershell
.\run.bat
```

The script will:
- Check for Java and Maven
- Build the project
- Start the embedded Tomcat server
- Show you the URL to access the application










