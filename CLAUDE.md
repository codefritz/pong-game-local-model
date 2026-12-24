# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is an enhanced Pong game implementation with multiple advanced features built in a single HTML file. The project includes:

- Responsive game field that takes 90% of screen dimensions
- Enhanced 3D ball effect with dramatic scaling (0.1 to 1.0)
- Visual speed display as a colored progress bar
- Boost system with consumption and refill mechanics
- Win detection when a player reaches 10 points
- Win overlay with restart instructions
- Mobile optimization with touch controls for mobile devices
- Local model integration capabilities

## Key Files and Structure

- `pong-game-enhanced.html` - Main game implementation containing all HTML, CSS, and JavaScript
- `server.js` - Node.js server that serves the game and provides API endpoints
- `package.json` - Dependencies and scripts for development and deployment
- `README.md` - Project documentation and setup instructions

## Development Commands

### Installation
```bash
npm install
```

### Running the Game
```bash
# Start the server
npm start

# Development mode with auto-restart
npm run dev
```

### Testing Mobile Controls
To test mobile controls on desktop:
1. Open browser developer tools
2. Enable device toolbar (usually Ctrl+Shift+M or Cmd+Shift+M)
3. Select a mobile device or use responsive mode
4. The touch controls should appear at the bottom of the screen

## Architecture and Implementation Details

The game is implemented as a single HTML file with embedded CSS and JavaScript, using HTML5 Canvas for rendering. Key technical aspects include:

- Physics-based ball movement and collision detection
- Gradient effects for 3D appearance
- Keyboard event handling for controls
- State management for game objects and player stats
- Boost system with refill mechanics
- Responsive design that works on both desktop and mobile

The server.js file provides:
- Static file serving for the game files
- API endpoint `/api/model` for local model integration (placeholder)
- Health check endpoint `/health`

## Mobile Support Implementation

Mobile controls are implemented through:
1. Detection of mobile devices using user agent strings
2. Touch event handling for mobile devices
3. Mouse event handling for desktop testing in responsive mode
4. CSS styling for mobile control buttons that adapt to screen size

The touch controls appear at the bottom of the screen on mobile devices or when in responsive mode (≤768px width), and include up/down buttons for paddle movement.

## Local Model Integration

The server is configured with an `/api/model` endpoint ready for local model requests, making it easy to extend with AI capabilities. The game logic runs locally without internet connection.