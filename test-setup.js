const http = require('http');
const fs = require('fs');
const path = require('path');

console.log('🧪 Testing Sharpener Projects setup...\n');

// Test 1: Check if required files exist
const requiredFiles = [
    'sharpner.js',
    'task3.js',
    'package.json',
    'README.md',
    '.vscode/launch.json',
    '.vscode/settings.json'
];

console.log('📁 Checking required files...');
let filesOk = true;
requiredFiles.forEach(file => {
    if (fs.existsSync(file)) {
        console.log(`✅ ${file}`);
    } else {
        console.log(`❌ ${file} - MISSING`);
        filesOk = false;
    }
});

if (!filesOk) {
    console.log('\n❌ Some required files are missing. Please run setup.sh or setup.bat first.');
    process.exit(1);
}

// Test 2: Check if dependencies are installed
console.log('\n📦 Checking dependencies...');
try {
    require('express');
    console.log('✅ express');
} catch (e) {
    console.log('❌ express - not installed');
    console.log('Run: npm install');
    process.exit(1);
}

try {
    require('body-parser');
    console.log('✅ body-parser');
} catch (e) {
    console.log('❌ body-parser - not installed');
    console.log('Run: npm install');
    process.exit(1);
}

// Test 3: Test server startup
console.log('\n🚀 Testing server startup...');
const express = require('express');
const app = express();
const PORT = 3001; // Use different port for testing

app.get('/test', (req, res) => {
    res.json({ status: 'ok', message: 'Server is working!' });
});

const server = app.listen(PORT, () => {
    console.log(`✅ Test server started on port ${PORT}`);
    
    // Test HTTP request
    const options = {
        hostname: 'localhost',
        port: PORT,
        path: '/test',
        method: 'GET'
    };

    const req = http.request(options, (res) => {
        let data = '';
        res.on('data', (chunk) => {
            data += chunk;
        });
        res.on('end', () => {
            try {
                const response = JSON.parse(data);
                if (response.status === 'ok') {
                    console.log('✅ HTTP request test passed');
                    console.log('\n🎉 All tests passed! Your setup is ready.');
                    console.log('\n📝 Next steps:');
                    console.log('   1. Open VS Code: code .');
                    console.log('   2. Install recommended extensions');
                    console.log('   3. Start developing: npm start');
                    console.log('   4. Open http://localhost:3000');
                } else {
                    console.log('❌ HTTP request test failed');
                }
            } catch (e) {
                console.log('❌ HTTP request test failed - Invalid JSON response');
            }
            server.close();
        });
    });

    req.on('error', (e) => {
        console.log(`❌ HTTP request test failed: ${e.message}`);
        server.close();
    });

    req.end();
});

server.on('error', (e) => {
    console.log(`❌ Server startup failed: ${e.message}`);
    process.exit(1);
});