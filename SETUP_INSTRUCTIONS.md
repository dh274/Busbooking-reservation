# Setup Instructions for Bus Reservation System

## Prerequisites Installation

### 1. Install Java Development Kit (JDK) 11 or higher

**Option A: Download from Oracle**
1. Go to https://www.oracle.com/java/technologies/downloads/
2. Download JDK 11 or higher for Windows
3. Run the installer and follow the setup wizard
4. Add Java to your PATH environment variable

**Option B: Use OpenJDK (Recommended)**
1. Download from https://adoptium.net/
2. Choose JDK 11 or higher for Windows
3. Run the installer

**Verify Installation:**
```cmd
java -version
javac -version
```

### 2. Install Maven

1. Download Maven from https://maven.apache.org/download.cgi
2. Extract to a folder (e.g., C:\apache-maven-3.9.5)
3. Add Maven to your PATH environment variable:
   - Add `C:\apache-maven-3.9.5\bin` to your PATH
4. Create environment variable `MAVEN_HOME` pointing to `C:\apache-maven-3.9.5`

**Verify Installation:**
```cmd
mvn -version
```

### 3. Install MySQL

1. Download MySQL from https://dev.mysql.com/downloads/mysql/
2. Install MySQL Server
3. Remember the root password you set during installation
4. Start MySQL service

### 4. Install Apache Tomcat

1. Download Tomcat from https://tomcat.apache.org/download-90.cgi
2. Extract to a folder (e.g., C:\apache-tomcat-9.0.xx)
3. Start Tomcat by running `bin\startup.bat`

## Project Setup

### 1. Database Setup

1. Open MySQL command line or MySQL Workbench
2. Create database:
```sql
CREATE DATABASE bus_reservation;
```

3. Run the SQL script:
```cmd
mysql -u root -p bus_reservation < database_schema.sql
```

### 2. Update Database Configuration

Edit `src/main/java/com/busticket/config/DatabaseConfig.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/bus_reservation";
private static final String USERNAME = "root";
private static final String PASSWORD = "your_mysql_password";
```

### 3. Build and Deploy

1. Open Command Prompt in project directory
2. Build the project:
```cmd
mvn clean package
```

3. Deploy to Tomcat:
```cmd
copy target\bus-reservation-system-1.0.0.war C:\apache-tomcat-9.0.xx\webapps\
```

4. Access the application:
```
http://localhost:8080/bus-reservation-system-1.0.0/
```

## Alternative: Run without Maven

If you prefer not to install Maven, I can create a simplified version that can be compiled directly with javac. Let me know if you'd like me to create that version instead.

## Troubleshooting

### Common Issues:

1. **"java is not recognized"**
   - Java is not installed or not in PATH
   - Solution: Install JDK and add to PATH

2. **"mvn is not recognized"**
   - Maven is not installed or not in PATH
   - Solution: Install Maven and add to PATH

3. **Database connection error**
   - MySQL is not running
   - Wrong credentials in DatabaseConfig.java
   - Database doesn't exist

4. **404 Error on servlets**
   - WAR file not deployed correctly
   - Tomcat not running
   - Check web.xml configuration

Would you like me to create a simplified version that doesn't require Maven, or would you prefer to install the prerequisites first?














