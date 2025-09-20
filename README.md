# Directory Structure Viewer

A Google Drive-style file explorer that displays your project's directory structure with search, recent files, starred files, and the ability to open HTML files directly in the browser.

## Features

- 🌳 **Interactive Tree View**: Expand/collapse folders with a click
- 🔍 **Search Functionality**: Find files and folders quickly
- 📊 **File Statistics**: See file and folder counts
- 🎨 **Modern UI**: Clean, responsive design with file type icons
- 📱 **Mobile Friendly**: Works on all device sizes
- ⚡ **Fast Loading**: Efficient directory traversal

## Getting Started

### Prerequisites

- Node.js (version 14 or higher)
- npm (comes with Node.js)

### Installation

1. Install dependencies:
   ```bash
   npm install
   ```

2. Start the server:
   ```bash
   npm start
   ```

3. Open your browser and go to:
   ```
   http://localhost:3000
   ```

### Development Mode

For development with auto-restart on file changes:
```bash
npm run dev
```

## Usage

- **Navigate**: Click on folder icons to expand/collapse directories
- **Search**: Use the search box to filter files and folders
- **Expand All**: Click "Expand All" to open all folders
- **Collapse All**: Click "Collapse All" to close all folders
- **Refresh**: Click "Refresh" to reload the directory structure

## File Type Support

The viewer recognizes and displays appropriate icons for:
- Web files: HTML, CSS, JavaScript, TypeScript, Vue, Svelte
- Programming languages: Python, Java, C++, C, PHP, Ruby, Go, Rust
- Data files: JSON, YAML, XML, SQL
- Documents: Markdown, PDF, Office files
- Images: PNG, JPG, GIF, SVG
- Archives: ZIP, RAR, 7Z, TAR

## API Endpoints

- `GET /api/directory` - Returns the complete directory structure
- `GET /api/file/*` - Returns file content for preview (text files only)

## Security

- The server only serves files within the project directory
- File preview is limited to text-based file types
- Hidden system files and common build directories are excluded

## Customization

You can customize the appearance by modifying the CSS in `index.html` or add new file type icons in the `getFileIcon()` function.

## License

MIT License - feel free to use this project for your own needs!
