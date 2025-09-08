@echo off
setlocal EnableDelayedExpansion

echo.
echo =====================================
echo   Mobile Guard Antivirus - GitHub Deploy
echo   ZPlus CyberTech
echo =====================================
echo.

REM Check if Git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git is not installed on this system.
    echo.
    echo 📥 To deploy to GitHub, you need Git installed:
    echo.
    echo 1. Download Git from: https://git-scm.com/download/windows
    echo 2. Install Git with default settings
    echo 3. Restart Command Prompt/PowerShell
    echo 4. Run this script again
    echo.
    echo 🔄 Alternative: Manual Upload Method
    echo.
    echo 1. Go to: https://github.com/Scary7515/newantivirus
    echo 2. Click "Add file" → "Upload files"
    echo 3. Drag and drop all project files
    echo 4. Commit changes
    echo.
    echo 📂 Files to upload:
    echo    - All .tsx, .ts, .json files
    echo    - components/ folder
    echo    - public/ folder  
    echo    - dist/ folder (production build)
    echo    - README-GITHUB.md (rename to README.md)
    echo    - All other project files
    echo.
    pause
    exit /b 1
)

echo ✅ Git is installed. Proceeding with deployment...
echo.

REM Check if this is already a Git repository
if not exist ".git" (
    echo 📁 Initializing Git repository...
    git init
    echo ✅ Git repository initialized
    echo.
)

REM Set up Git configuration if needed
git config user.name >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚙️ Git configuration needed. Please enter your details:
    echo.
    set /p userName="Enter your name: "
    set /p userEmail="Enter your email: "
    git config user.name "!userName!"
    git config user.email "!userEmail!"
    echo ✅ Git configured successfully
    echo.
)

REM Add remote repository if not exists
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo 🔗 Adding GitHub repository...
    git remote add origin https://github.com/Scary7515/newantivirus.git
    echo ✅ Remote repository added
    echo.
)

REM Copy README for GitHub
if exist "README-GITHUB.md" (
    echo 📄 Preparing README for GitHub...
    copy "README-GITHUB.md" "README.md" >nul
    echo ✅ README prepared
    echo.
)

REM Stage all files
echo 📦 Staging files for commit...
git add .
echo ✅ Files staged

REM Create commit
echo 💾 Creating commit...
git commit -m "Deploy Mobile Guard Antivirus v1.0.0

🛡️ Mobile Guard Antivirus by ZPlus CyberTech
Complete mobile security application with:

✅ Real-time threat detection and scanning
✅ System optimization with performance metrics
✅ Privacy protection with permission management  
✅ Web protection with URL safety checking
✅ PWA support with offline capabilities
✅ Mobile-responsive design
✅ Production-ready build

Tech Stack: React 19.1.1, TypeScript 5.8.2, Vite 6.2.0
Company: ZPlus CyberTech (https://zpluscybertech.com)
Status: Production Ready ✅"

if %errorlevel% neq 0 (
    echo ⚠️ Nothing to commit or commit failed
    echo.
)

REM Set main branch
echo 🌿 Setting up main branch...
git branch -M main

REM Push to GitHub
echo 🚀 Pushing to GitHub...
echo Repository: https://github.com/Scary7515/newantivirus.git
echo.

git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo 🎉 SUCCESS! Project deployed to GitHub!
    echo =====================================
    echo.
    echo 🔗 Repository: https://github.com/Scary7515/newantivirus
    echo 🌐 Live Demo: https://scary7515.github.io/newantivirus/
    echo 🏢 Company: https://zpluscybertech.com
    echo.
    echo 📋 Next Steps:
    echo 1. Go to GitHub repository settings
    echo 2. Enable GitHub Pages (Settings → Pages)
    echo 3. Set source to 'Deploy from branch: main'
    echo 4. Your app will be live in a few minutes!
    echo.
    echo ✨ Mobile Guard Antivirus is now live on GitHub!
) else (
    echo.
    echo ❌ Push failed. This might be due to:
    echo 1. Authentication required (GitHub login)
    echo 2. Repository access permissions
    echo 3. Network connectivity issues
    echo.
    echo 🔄 Try these solutions:
    echo 1. Ensure you're logged into GitHub
    echo 2. Check repository permissions
    echo 3. Try: git push -u origin main --force
    echo.
    echo 📧 Or upload manually to: https://github.com/Scary7515/newantivirus
)

echo.
pause
