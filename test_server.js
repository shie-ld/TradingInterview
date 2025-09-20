const express = require('express');
const path = require('path');

const app = express();
const PORT = 3001;

// Serve static files
app.use(express.static('.'));

// Start server
app.listen(PORT, () => {
    console.log(`🚀 Static test server running at http://localhost:${PORT}`);
    console.log(`📁 Serving static files from: ${process.cwd()}`);
    console.log(`\nOpen http://localhost:${PORT} in your browser to test`);
    console.log(`\nPress Ctrl+C to stop the server`);
});

// Handle graceful shutdown
process.on('SIGINT', () => {
    console.log('\n👋 Shutting down test server...');
    process.exit(0);
});
