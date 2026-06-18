@echo off
setlocal

echo ==========================================
echo    LevelUp Fitness (InMo) Setup Script
echo ==========================================
echo.

:: Check for Node.js
echo Checking for Node.js...
where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Node.js is not installed. Please install it from https://nodejs.org/
    pause
    exit /b 1
)
echo [OK] Node.js found.

:: Check for Python
echo Checking for Python...
where python >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Python is not installed. Please install it from https://www.python.org/
    echo Make sure to check "Add Python to PATH" during installation.
    pause
    exit /b 1
)
echo [OK] Python found.

:: Install Node.js dependencies
echo.
echo Installing Node.js dependencies...
call npm install
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Failed to install Node.js dependencies.
    pause
    exit /b 1
)
echo [OK] Node.js dependencies installed.

:: Install Python dependencies
echo.
echo Installing Python dependencies...
python -m pip install --upgrade pip
python -m pip install opencv-python mediapipe numpy
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Failed to install Python dependencies.
    pause
    exit /b 1
)
echo [OK] Python dependencies installed.

echo.
echo ==========================================
echo   Setup Complete! You can now run the app
echo   using launch_inmo.bat
echo ==========================================
echo.
pause
