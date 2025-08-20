#!/bin/bash

# Sharpener Projects - Quick Setup Script for VS Code

echo "🚀 Setting up Sharpener Projects for VS Code..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js from https://nodejs.org/"
    exit 1
fi

# Check if VS Code is installed
if ! command -v code &> /dev/null; then
    echo "❌ VS Code is not installed or not in PATH. Please install VS Code from https://code.visualstudio.com/"
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo "✅ npm version: $(npm --version)"
echo ""

# Install main dependencies
echo "📦 Installing main dependencies..."
npm install
echo ""

# Install nodemon for development
echo "📦 Installing development dependencies..."
npm install --save-dev nodemon
echo ""

# Function to install dependencies for a project
install_project_deps() {
    local project_path="$1"
    local project_name="$2"
    
    if [ -f "$project_path/package.json" ]; then
        echo "📦 Installing dependencies for $project_name..."
        cd "$project_path"
        npm install
        cd - > /dev/null
    fi
}

# Install dependencies for individual projects
echo "📦 Installing dependencies for individual projects..."
install_project_deps "busbooking" "Bus Booking"
install_project_deps "expressroutes" "Express Routes"
install_project_deps "get request from html" "Get Request from HTML"
install_project_deps "controllers in ecommerce" "Controllers in E-commerce"

echo ""
echo "🎉 Setup complete!"
echo ""

# Run validation test
echo "🧪 Running validation test..."
npm run test-setup
echo ""

echo "📝 Next steps:"
echo "   1. Open VS Code: code ."
echo "   2. Install recommended extensions when prompted"
echo "   3. Try running: npm start"
echo "   4. Open http://localhost:3000 in your browser"
echo ""
echo "🔧 Available scripts:"
echo "   npm start                - Run main sharpner.js app"
echo "   npm run start:task3      - Run task3.js app"
echo "   npm run start:ecommerce  - Run e-commerce API"
echo "   npm run dev              - Run with auto-reload"
echo ""
echo "Happy coding! 🎯"