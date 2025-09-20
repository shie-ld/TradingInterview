const fs = require('fs');
const path = require('path');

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

// Generate the directory structure
console.log('Generating static directory structure...');
const rootPath = process.cwd();
const structure = {
    name: path.basename(rootPath),
    type: 'folder',
    path: '',
    children: buildDirectoryStructure(rootPath)
};

// Write to public directory
const publicDir = path.join(rootPath, 'public');
if (!fs.existsSync(publicDir)) {
    fs.mkdirSync(publicDir);
}

const outputPath = path.join(publicDir, 'directory.json');
fs.writeFileSync(outputPath, JSON.stringify(structure, null, 2));

console.log(`✅ Directory structure saved to: ${outputPath}`);
console.log(`📊 Total items: ${countItems(structure)}`);

function countItems(item) {
    let count = 0;
    if (item.children) {
        count += item.children.length;
        item.children.forEach(child => {
            count += countItems(child);
        });
    }
    return count;
}
