const express = require('express');
const path = require('path');
const fs = require('fs');

const app = express();
const PORT = 3000;

// Serve static files
app.use(express.static('.'));

// Function to recursively build directory structure
function buildDirectoryStructure(dirPath, relativePath = '') {
    const items = [];
    
    try {
        const entries = fs.readdirSync(dirPath, { withFileTypes: true });
        
        // Sort entries: directories first, then files
        entries.sort((a, b) => {
            if (a.isDirectory() && !b.isDirectory()) return -1;
            if (!a.isDirectory() && b.isDirectory()) return 1;
            return a.name.localeCompare(b.name);
        });
        
        for (const entry of entries) {
            const fullPath = path.join(dirPath, entry.name);
            const itemPath = relativePath ? path.join(relativePath, entry.name) : entry.name;
            
            if (entry.isDirectory()) {
                // Skip common directories that shouldn't be displayed
                const skipDirs = ['node_modules', '.git', '.vscode', '.idea', 'dist', 'build', 'coverage'];
                if (skipDirs.includes(entry.name)) {
                    continue;
                }
                
                const children = buildDirectoryStructure(fullPath, itemPath);
                items.push({
                    name: entry.name,
                    type: 'folder',
                    path: itemPath,
                    children: children
                });
            } else {
                // Skip common files that shouldn't be displayed
                const skipFiles = ['.DS_Store', 'Thumbs.db', '.gitignore', '.env'];
                if (skipFiles.includes(entry.name)) {
                    continue;
                }
                
                items.push({
                    name: entry.name,
                    type: 'file',
                    path: itemPath,
                    size: fs.statSync(fullPath).size
                });
            }
        }
    } catch (error) {
        console.error(`Error reading directory ${dirPath}:`, error.message);
    }
    
    return items;
}

// API endpoint to get directory structure
app.get('/api/directory', (req, res) => {
    try {
        const rootPath = process.cwd();
        const structure = {
            name: path.basename(rootPath),
            type: 'folder',
            path: '',
            children: buildDirectoryStructure(rootPath)
        };
        
        res.json(structure);
    } catch (error) {
        console.error('Error building directory structure:', error);
        res.status(500).json({ error: 'Failed to build directory structure' });
    }
});

// Serve HTML files directly (so they render properly in browser)
app.get('/api/file/*', (req, res) => {
    try {
        const filePath = req.params[0];
        const fullPath = path.join(process.cwd(), filePath);
        
        // Security check - ensure the file is within the project directory
        if (!fullPath.startsWith(process.cwd())) {
            return res.status(403).send('Access denied');
        }
        
        if (!fs.existsSync(fullPath)) {
            return res.status(404).send('File not found');
        }
        
        const stats = fs.statSync(fullPath);
        if (stats.isDirectory()) {
            return res.status(400).send('Path is a directory');
        }
        
        const ext = path.extname(fullPath).toLowerCase();
        
        // Serve HTML files with proper content type
        if (ext === '.html') {
            res.setHeader('Content-Type', 'text/html; charset=utf-8');
            const content = fs.readFileSync(fullPath, 'utf8');
            return res.send(content);
        }
        
        // For other file types, serve as JSON for preview
        const textExtensions = ['.txt', '.js', '.css', '.json', '.md', '.py', '.java', '.cpp', '.c', '.php', '.rb', '.go', '.rs', '.ts', '.tsx', '.jsx', '.vue', '.svelte', '.xml', '.yaml', '.yml', '.sql', '.sh', '.bat', '.ps1'];
        
        if (!textExtensions.includes(ext)) {
            return res.status(400).json({ error: 'File type not supported for preview' });
        }
        
        const content = fs.readFileSync(fullPath, 'utf8');
        res.json({ content, size: stats.size, modified: stats.mtime });
    } catch (error) {
        console.error('Error reading file:', error);
        res.status(500).send('Failed to read file');
    }
});

// Start server
app.listen(PORT, () => {
    console.log(`🚀 Directory Structure Viewer running at http://localhost:${PORT}`);
    console.log(`📁 Serving directory: ${process.cwd()}`);
    console.log(`\nPress Ctrl+C to stop the server`);
});

// Handle graceful shutdown
process.on('SIGINT', () => {
    console.log('\n👋 Shutting down server...');
    process.exit(0);
});
