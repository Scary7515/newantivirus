@echo off
setlocal

REM Mobile Guard Antivirus Deployment Script
REM ZPlus CyberTech - Production Deployment

echo 🚀 Starting Mobile Guard Antivirus Deployment...
echo =====================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm is not installed. Please install npm first.
    pause
    exit /b 1
)

echo ✅ Node.js and npm are installed

REM Install dependencies
echo.
echo 📦 Installing dependencies...
call npm install

if %errorlevel% neq 0 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)

echo ✅ Dependencies installed successfully

REM Build for production
echo.
echo 🏗️ Building for production...
call npm run build:prod

if %errorlevel% neq 0 (
    echo ❌ Production build failed
    pause
    exit /b 1
)

echo ✅ Production build completed successfully

REM Check if dist directory exists
if not exist "dist" (
    echo ❌ Distribution directory not found
    pause
    exit /b 1
)

echo.
echo 📊 Build Statistics:
echo --------------------
dir dist

echo.
echo 🎉 Deployment build completed successfully!
echo =====================================
echo.

echo 📋 Next Steps:
echo 1. Upload the 'dist' folder to your web server
echo 2. Configure your server to serve index.html for all routes
echo 3. Set up HTTPS for PWA functionality
echo 4. Configure CSP headers for security
echo.
echo 💡 To preview the production build locally:
echo    npm run preview:prod

echo.
echo 🔗 ZPlus CyberTech: https://zpluscybertech.com
echo ✨ Mobile Guard Antivirus is ready for deployment!

pause
