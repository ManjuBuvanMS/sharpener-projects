# VS Code Development Patterns Guide

This guide covers common development patterns and workflows when working with the Sharpener Projects in VS Code.

## Project Categories and Patterns

### 1. Basic Express Servers
**Files:** `sharpner.js`, `task3.js`
- Simple message handling applications
- Basic form processing
- File I/O operations

**Development Pattern:**
```bash
# Start the server
npm start
# or for auto-reload during development
npm run dev
```

**Key Features to Practice:**
- Route handling (`GET`, `POST`)
- Body parsing
- File system operations
- Basic HTML generation

### 2. E-commerce APIs
**Directories:** `ecommerce API/`, `ecommerce-api/`
- RESTful API design
- Product management
- Cart operations
- User management

**Development Pattern:**
```bash
# Navigate to project
cd "ecommerce API"
npm install
npm start

# Test API endpoints with Thunder Client or curl
curl http://localhost:4000/products
```

**Key Features to Practice:**
- REST API design
- CRUD operations
- Route modularization
- Service layer pattern

### 3. Full-Stack Applications
**Directories:** `Full stack Booking Appointment App/`, `Full stack Expense App/`
- Frontend + Backend integration
- Database operations
- User interface components

**Development Pattern:**
```bash
cd "Full stack Booking Appointment App"
npm install
npm start

# Open Live Server for frontend files
# Use Thunder Client for API testing
```

**Key Features to Practice:**
- Frontend-backend communication
- Database integration
- Form handling
- AJAX/Fetch operations

### 4. Database Projects
**Directories:** `many to many associations/`, `SQL/`, `sequlise/`
- ORM usage (Sequelize)
- Database relationships
- SQL operations

**Development Pattern:**
```bash
# Make sure your database server is running
cd "many to many associations"
npm install
# Update database configuration
npm start
```

**Key Features to Practice:**
- Database modeling
- Sequelize ORM
- Associations and relationships
- Migration patterns

## VS Code Workflow Patterns

### 1. Multi-Project Development
```
1. Open workspace: File > Open Workspace from File > sharpener-projects.code-workspace
2. Use folder structure in Explorer panel
3. Open multiple terminals for different projects
4. Use split editor for comparing files
```

### 2. Debugging Workflow
```
1. Set breakpoints by clicking line numbers
2. Go to Run and Debug panel (Ctrl+Shift+D)
3. Select appropriate debug configuration
4. Press F5 to start debugging
5. Use Debug Console for testing expressions
```

### 3. API Testing Workflow
```
1. Install Thunder Client extension
2. Create new request collections
3. Test different endpoints
4. Save common requests for reuse
5. Use environment variables for different setups
```

### 4. Database Development Workflow
```
1. Install SQLTools extension
2. Configure database connections
3. Use SQL notebook features
4. Monitor query performance
5. Use database explorer for schema inspection
```

## Code Navigation Tips

### Quick File Access
- `Ctrl+P`: Quick file open
- `Ctrl+Shift+P`: Command palette
- `Ctrl+G`: Go to line
- `Ctrl+Shift+O`: Go to symbol in file

### Search and Replace
- `Ctrl+F`: Find in file
- `Ctrl+Shift+F`: Find in files
- `Ctrl+H`: Replace in file
- `Ctrl+Shift+H`: Replace in files

### Code Editing
- `Alt+Click`: Multiple cursors
- `Ctrl+D`: Select next occurrence
- `Shift+Alt+Down`: Duplicate line
- `Ctrl+/`: Toggle comment

## Testing Patterns

### Manual Testing
```bash
# Start the server
npm start

# Open browser
http://localhost:3000

# Test different endpoints
http://localhost:3000/products
http://localhost:3000/users
```

### API Testing with Thunder Client
```
1. Create new request
2. Set method (GET, POST, PUT, DELETE)
3. Add headers if needed
4. Add request body for POST/PUT
5. Send request and examine response
```

### Database Testing
```sql
-- Use SQLTools to run queries
SELECT * FROM users;
INSERT INTO products (name, price) VALUES ('Test Product', 29.99);
```

## Common Troubleshooting

### Port Already in Use
```bash
# Find process using port
netstat -ano | findstr :3000
# Kill process (Windows)
taskkill /PID <PID> /F

# Or use kill-port package
npx kill-port 3000
```

### Module Not Found
```bash
# Install missing dependencies
npm install

# Check if package.json exists
ls package.json

# Install specific package
npm install express
```

### Database Connection Issues
```javascript
// Check database configuration
const config = {
  host: 'localhost',
  user: 'root',
  password: 'password',
  database: 'mydb'
};

// Test connection
mysql.createConnection(config);
```

## Development Best Practices

### 1. Environment Variables
```javascript
// Use .env files for configuration
require('dotenv').config();
const PORT = process.env.PORT || 3000;
```

### 2. Error Handling
```javascript
// Always handle errors
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(500).send('Something broke!');
});
```

### 3. Code Organization
```
project/
├── routes/
├── controllers/
├── models/
├── middleware/
└── public/
```

### 4. Version Control
```bash
# Make frequent commits
git add .
git commit -m "Add user authentication"
git push origin main
```

## Performance Tips

### 1. Use Nodemon for Development
```bash
npm install -g nodemon
nodemon app.js
```

### 2. Enable VS Code Settings Sync
- Sign in to VS Code
- Enable Settings Sync
- Sync across devices

### 3. Use Workspace Settings
- Configure per-project settings
- Share settings with team
- Use .vscode/settings.json

---

This guide should help you establish effective development patterns while working with the Sharpener Projects in VS Code!