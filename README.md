# Sharpener Projects - VS Code Setup Guide

This repository contains a collection of Node.js and Express.js learning projects. This guide will help you set up and use these projects effectively in Visual Studio Code.

## Prerequisites

Before getting started, make sure you have the following installed:

- **Node.js** (version 14 or higher) - [Download here](https://nodejs.org/)
- **npm** (comes with Node.js)
- **Visual Studio Code** - [Download here](https://code.visualstudio.com/)
- **Git** - [Download here](https://git-scm.com/)

## Getting Started in VS Code

### 1. Clone and Open the Repository

```bash
git clone https://github.com/ManjuBuvanMS/sharpener-projects.git
cd sharpener-projects
code .
```

### 2. Recommended VS Code Extensions

Install these extensions for the best development experience:

**Essential Extensions:**
- **Node.js Extension Pack** - Complete Node.js development support
- **JavaScript (ES6) code snippets** - Useful code snippets
- **Auto Rename Tag** - Automatically rename paired HTML tags
- **Bracket Pair Colorizer** - Colorize matching brackets
- **GitLens** - Supercharge Git capabilities

**Database Extensions (for SQL projects):**
- **MySQL** - MySQL management
- **SQLTools** - Database management

**Optional but Recommended:**
- **Thunder Client** - REST API testing (alternative to Postman)
- **Live Server** - Live preview for HTML files
- **Prettier** - Code formatter
- **ESLint** - JavaScript linting

### 3. Project Structure Overview

```
sharpener-projects/
├── sharpner.js                          # Simple Express message app
├── task3.js                            # Another Express message app
├── ecommerce API/                       # E-commerce API project
├── ecommerce-api/                       # Another E-commerce API
├── Full stack Booking Appointment App/ # Booking system with frontend
├── Full stack Expense App/             # Expense tracking application
├── sellerproject/                      # Seller admin panel
├── many to many associations/          # Sequelize relationships
├── node task 4/                        # Basic Node.js tasks
├── Middelwaer creations/               # Express middleware examples
└── SQL/                                # SQL-related projects
```

## Running Individual Projects

### Simple Express Apps

For basic Express applications like `sharpner.js` and `task3.js`:

1. **Open integrated terminal** in VS Code (`Ctrl+` ` or `View > Terminal`)
2. **Install dependencies** (if package.json exists):
   ```bash
   npm install
   ```
3. **Run the application**:
   ```bash
   node sharpner.js
   ```
4. **Open your browser** and go to `http://localhost:3000`

### Projects with Package.json

For projects with their own package.json files:

1. **Navigate to the project directory**:
   ```bash
   cd "ecommerce API"
   ```
2. **Install dependencies**:
   ```bash
   npm install
   ```
3. **Run the project**:
   ```bash
   npm start
   # or
   node server.js
   ```

### Database Projects

For projects that use databases:

1. **Make sure your database server is running** (MySQL, etc.)
2. **Update database configuration** in the project files
3. **Install dependencies**:
   ```bash
   npm install
   ```
4. **Run migrations** (if applicable):
   ```bash
   npm run migrate
   ```
5. **Start the server**:
   ```bash
   npm start
   ```

## Debugging in VS Code

### Setting Up Debug Configuration

1. **Create a `.vscode` folder** in the root directory (if it doesn't exist)
2. **Create `launch.json`** file in `.vscode` folder with debug configurations
3. **Use the debug panel** (`Ctrl+Shift+D`) to run and debug your applications

### Quick Debug Setup

1. **Open the file you want to debug** (e.g., `sharpner.js`)
2. **Set breakpoints** by clicking on the line numbers
3. **Press F5** to start debugging
4. VS Code will prompt to create a debug configuration

## Working with Multiple Projects

### Using VS Code Workspaces

1. **Create a workspace file**:
   - Go to `File > Save Workspace As...`
   - Save as `sharpener-projects.code-workspace`

2. **Add folders to workspace**:
   - Right-click in Explorer panel
   - Select "Add Folder to Workspace"
   - Add individual project folders

### Managing Multiple Terminals

1. **Open multiple terminals**:
   - Click the `+` icon in the terminal panel
   - Use `Ctrl+Shift+` ` to create new terminal
2. **Rename terminals** for clarity:
   - Right-click on terminal tab
   - Select "Rename"

## Common Tasks

### Installing Dependencies for All Projects

Create a script to install dependencies for all projects:

```bash
# Run this from the root directory
find . -name "package.json" -not -path "./node_modules/*" -execdir npm install \;
```

### Running Tests

If projects have tests:
```bash
npm test
```

### Checking for Issues

Use VS Code's built-in problem detection:
- **View > Problems** (`Ctrl+Shift+M`) to see syntax errors and warnings

## Tips for Better Development Experience

### 1. Use Integrated Terminal
- Keep terminal open in VS Code for running commands
- Use `Ctrl+` ` to toggle terminal visibility

### 2. File Navigation
- Use `Ctrl+P` for quick file search
- Use `Ctrl+Shift+E` to focus on Explorer panel

### 3. Code Navigation
- Use `Ctrl+Click` on functions/variables to go to definition
- Use `F12` for "Go to Definition"
- Use `Ctrl+Shift+F` for project-wide search

### 4. Multi-cursor Editing
- Use `Ctrl+D` to select next occurrence of current word
- Use `Alt+Click` to place multiple cursors

### 5. Live Server for HTML Projects
- Install "Live Server" extension
- Right-click on HTML files and select "Open with Live Server"

## Troubleshooting

### Common Issues

**Port Already in Use:**
```bash
# Kill process using port 3000
npx kill-port 3000
```

**Module Not Found:**
```bash
# Install missing dependencies
npm install
```

**Permission Errors (Windows):**
- Run VS Code as Administrator
- Or use PowerShell with execution policy:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Database Connection Issues

1. **Check if database server is running**
2. **Verify connection strings** in configuration files
3. **Update credentials** in environment variables or config files

## Quick Start

### Automated Setup (Recommended)

**For Linux/Mac:**
```bash
./setup.sh
```

**For Windows:**
```cmd
setup.bat
```

### Manual Setup
```bash
# Install dependencies
npm install

# Start the main application
npm start

# Open your browser
http://localhost:3000
```

## Additional Resources

- [Development Patterns Guide](./DEVELOPMENT_GUIDE.md) - Detailed patterns and workflows
- [VS Code Node.js Tutorial](https://code.visualstudio.com/docs/nodejs/nodejs-tutorial)
- [Express.js Documentation](https://expressjs.com/)
- [Sequelize Documentation](https://sequelize.org/)
- [Node.js Best Practices](https://github.com/goldbergyoni/nodebestpractices)

## Contributing

When working on these projects:

1. **Create feature branches** for new work
2. **Write descriptive commit messages**
3. **Test your changes** before committing
4. **Document any new setup requirements**

---

Happy coding! 🚀

If you encounter any issues with this setup, please check the troubleshooting section or create an issue in the repository.