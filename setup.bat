@echo off
REM ============================================================
REM Smart Study Planner - Initial Setup Script (Windows)
REM ============================================================

echo.
echo ============================================================
echo   Smart Study Planner - Setup Script
echo ============================================================
echo.

REM Check if Java is available
java -version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Java is not installed or not in PATH.
    echo Please install Java 21 or later from: https://adoptium.net/
    echo After installing, restart this script.
    pause
    exit /b 1
)
echo [OK] Java found.

REM Check if MySQL is available
mysql --version >nul 2>&1
if errorlevel 1 (
    echo [WARNING] MySQL command-line client not found in PATH.
    echo Make sure MySQL 8 is installed and running.
    echo You may need to run the SQL script manually.
) else (
    echo [OK] MySQL client found.
)

echo.
echo ============================================================
echo   Database Setup
echo ============================================================
echo.
echo Please enter your MySQL credentials:
echo.

set /p DB_USER="MySQL Username (default: root): "
if "%DB_USER%"=="" set DB_USER=root

set /p DB_PASSWORD="MySQL Password: "

echo.
echo Creating database 'study_planner'...

mysql -u %DB_USER% -p%DB_PASSWORD% < database\init.sql 2>nul
if errorlevel 1 (
    echo [WARNING] Could not auto-create database. Please run manually:
    echo   mysql -u root -p ^< database\init.sql
) else (
    echo [OK] Database 'study_planner' created successfully.
)

echo.
echo ============================================================
echo   Building Application
echo ============================================================
echo.
echo Compiling the project (this may take a few minutes on first run)...
call mvnw.cmd clean compile -q

if errorlevel 1 (
    echo [ERROR] Compilation failed. Please check the error messages above.
    pause
    exit /b 1
)

echo [OK] Project compiled successfully!
echo.
echo ============================================================
echo   Setup Complete!
echo ============================================================
echo.
echo To start the application, run:
echo   start.bat
echo.
echo Or set your DB password and run:
echo   set DB_PASSWORD=your_mysql_password
echo   mvnw.cmd spring-boot:run
echo.
echo The application will be available at: http://localhost:8080
echo.
pause
