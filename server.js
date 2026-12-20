// Node.js server for local Pong game with model integration
const express = require('express');
const path = require('path');
const app = express();
const port = 3000;

// Serve static files from the current directory
app.use(express.static(path.join(__dirname)));

// Serve the main game page
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'pong-game-enhanced.html'));
});

// API endpoint for local model interaction (placeholder)
app.get('/api/model', (req, res) => {
    res.json({
        status: 'ready',
        message: 'Local model integration endpoint',
        timestamp: new Date().toISOString()
    });
});

// Health check endpoint
app.get('/health', (req, res) => {
    res.json({
        status: 'healthy',
        service: 'pong-game-server',
        timestamp: new Date().toISOString()
    });
});

// Start the server
app.listen(port, () => {
    console.log(`Pong game server running at http://localhost:${port}`);
    console.log(`Game available at http://localhost:${port}/`);
});

module.exports = app;