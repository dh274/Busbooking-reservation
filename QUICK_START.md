# Quick Start Guide

## ⚠️ Prerequisites Required

You need to install these before running:

1. **Java JDK 11+** - [Download here](https://adoptium.net/)
2. **Maven 3.6+** - [Download here](https://maven.apache.org/download.cgi)
3. **MySQL** - Make sure it's installed and running

---

## 🚀 Fastest Way to Run

### Step 1: Install Java and Maven

**Java:**
- Download from https://adoptium.net/
- Install and add to PATH
- Verify: `java -version`

**Maven:**
- Download from https://maven.apache.org/download.cgi
- Extract to a folder (e.g., `C:\apache-maven-3.9.5`)
- Add `bin` folder to PATH
- Set `MAVEN_HOME` environment variable
- Verify: `mvn -version`

### Step 2: Set up Database

```powershell
# Create database (in MySQL)
CREATE DATABASE bus_reservation;

# Run SQL script
mysql -u root -p bus_reservation < database_schema.sql
```

### Step 3: Run the Application

**In PowerShell:**
```powershell
.\setup-and-run.ps1
```

**Or directly:**
```powershell
mvn clean package tomcat7:run
```

### Step 4: Open Browser

Go to: **http://localhost:8080**

---

## 📋 Alternative: Use the Setup Script

Run the PowerShell setup script:
```powershell
.\setup-and-run.ps1
```

This script will:
- ✓ Check if Java is installed
- ✓ Check if Maven is installed
- ✓ Run the application if both are available
- ✓ Show download links if prerequisites are missing

---

## ⚡ One-Command Run (after installing prerequisites)

```powershell
mvn clean package tomcat7:run
```

Then open: **http://localhost:8080**

---

## ❌ Current Status

Based on system check:
- ✗ Java is NOT installed
- ✗ Maven is NOT installed

**You must install these first before the application can run.**

---

## 📖 Detailed Instructions

See `HOW_TO_RUN.md` for complete setup instructions and troubleshooting.










