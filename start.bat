@echo off
REM ============================================================
REM Smart Study Planner - Start Script (Windows)
REM ============================================================

echo.
echo ============================================================
echo   Smart Study Planner - Starting Application
echo ============================================================
echo.

REM Set database credentials (edit these for your setup)
if "%DB_USER%"=="" set DB_USER=root
if "%DB_PASSWORD%"=="" (
    set /p DB_PASSWORD="Enter MySQL password for user '%DB_USER%': "
)

set DB_HOST=localhost
set DB_PORT=3306
set DB_NAME=study_planner

echo.
echo Database: %DB_NAME% @ %DB_HOST%:%DB_PORT%
echo User:     %DB_USER%
echo.
echo Starting Spring Boot application...
echo Application will be available at: http://localhost:8080
echo Press Ctrl+C to stop the server.
echo.

call mvnw.cmd spring-boot:run
