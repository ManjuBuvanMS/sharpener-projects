@echo off
REM Sharpener Projects - Quick Setup Script for VS Code (Windows)

echo 🚀 Setting up Sharpener Projects for VS Code...
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Check if VS Code is installed
code --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ VS Code is not installed or not in PATH. Please install VS Code from https://code.visualstudio.com/
    pause
    exit /b 1
)

echo ✅ Node.js version:
node --version
echo ✅ npm version:
npm --version
echo.

REM Install main dependencies
echo 📦 Installing main dependencies...
npm install
echo.

REM Install nodemon for development
echo 📦 Installing development dependencies...
npm install --save-dev nodemon
echo.

REM Install dependencies for individual projects with package.json
echo 📦 Installing dependencies for individual projects...

if exist "busbooking\package.json" (
    echo 📦 Installing dependencies for Bus Booking...
    cd busbooking
    npm install
    cd ..
)

if exist "expressroutes\package.json" (
    echo 📦 Installing dependencies for Express Routes...
    cd expressroutes
    npm install
    cd ..
)

if exist "get request from html\package.json" (
    echo 📦 Installing dependencies for Get Request from HTML...
    cd "get request from html"
    npm install
    cd ..
)

if exist "controllers in ecommerce\package.json" (
    echo 📦 Installing dependencies for Controllers in E-commerce...
    cd "controllers in ecommerce"
    npm install
    cd ..
)

echo.
echo 🎉 Setup complete!
echo.

REM Run validation test
echo 🧪 Running validation test...
npm run test-setup
echo.

echo 📝 Next steps:
echo    1. Open VS Code: code .
echo    2. Install recommended extensions when prompted
echo    3. Try running: npm start
echo    4. Open http://localhost:3000 in your browser
echo.
echo 🔧 Available scripts:
echo    npm start                - Run main sharpner.js app
echo    npm run start:task3      - Run task3.js app
echo    npm run start:ecommerce  - Run e-commerce API
echo    npm run dev              - Run with auto-reload
echo.
echo Happy coding! 🎯
pause