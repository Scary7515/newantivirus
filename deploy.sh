#!/bin/bash

# Mobile Guard Antivirus Deployment Script
# ZPlus CyberTech - Production Deployment

echo "🚀 Starting Mobile Guard Antivirus Deployment..."
echo "=====================================\n"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install npm first."
    exit 1
fi

echo "✅ Node.js and npm are installed"

# Install dependencies
echo "\n📦 Installing dependencies..."
npm install

if [ $? -ne 0 ]; then
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo "✅ Dependencies installed successfully"

# Run type checking
echo "\n🔍 Running type checks..."
npm run typecheck

if [ $? -ne 0 ]; then
    echo "⚠️ Type checking failed, but continuing..."
fi

# Build for production
echo "\n🏗️ Building for production..."
npm run build:prod

if [ $? -ne 0 ]; then
    echo "❌ Production build failed"
    exit 1
fi

echo "✅ Production build completed successfully"

# Check if dist directory exists
if [ ! -d "dist" ]; then
    echo "❌ Distribution directory not found"
    exit 1
fi

echo "\n📊 Build Statistics:"
echo "--------------------"
du -sh dist/
echo "Files in dist:"
ls -la dist/

echo "\n🎉 Deployment build completed successfully!"
echo "=====================================\n"

echo "📋 Next Steps:"
echo "1. Upload the 'dist' folder to your web server"
echo "2. Configure your server to serve index.html for all routes"
echo "3. Set up HTTPS for PWA functionality"
echo "4. Configure CSP headers for security"
echo "\n💡 To preview the production build locally:"
echo "   npm run preview:prod"

echo "\n🔗 ZPlus CyberTech: https://zpluscybertech.com"
echo "✨ Mobile Guard Antivirus is ready for deployment!"
