# Enhanced Pong Game with Local Model Integration

A fully enhanced Pong game implementation that can work offline with local AI model integration capabilities.

## Features

- **Responsive Game Field**: 90% of screen dimensions
- **Enhanced 3D Ball Effect**: Ball size varies based on position with dramatic scaling (0.1 to 1.0)
- **Visual Speed Display**: Speed shown as a colored progress bar
- **Boost System**: Press Shift to activate boost for faster movement
- **Win Detection**: Game ends when a player reaches 10 points
- **Win Overlay**: Clear victory messages with restart instructions
- **Local Model Integration**: Server-based architecture ready for local AI models
- **Mobile Optimized**: Touch controls for mobile devices

## Features

- **Responsive Game Field**: 90% of screen dimensions
- **Enhanced 3D Ball Effect**: Ball size varies based on position with dramatic scaling (0.1 to 1.0)
- **Visual Speed Display**: Speed shown as a colored progress bar
- **Boost System**: Press Shift to activate boost for faster movement
- **Win Detection**: Game ends when a player reaches 10 points
- **Win Overlay**: Clear victory messages with restart instructions
- **Local Model Integration**: Server-based architecture ready for local AI models

## Getting Started

### Prerequisites
- Node.js (v14 or higher)
- npm (comes with Node.js)

### Installation

1. Clone or download this repository
2. Navigate to the project directory:
   ```bash
   cd pong-game-local-model
   ```
3. Install dependencies:
   ```bash
   npm install
   ```

### Running the Game

1. Start the server:
   ```bash
   npm start
   ```
2. Open your browser and navigate to `http://localhost:3000`

### Development Mode

For development with auto-restart:
```bash
npm run dev
```

## Local Model Integration

The server is configured to support integration with local AI models:

1. The `/api/model` endpoint is ready for local model requests
2. The server can be extended to handle local model inference
3. All game logic runs locally without internet connection

## Game Controls

- **Up/Down Arrow Keys**: Move player paddle
- **Space**: Pause game
- **Shift**: Activate boost (faster movement)
- **R**: Restart game after win

## Project Structure

```
pong-game-local-model/
├── pong-game-enhanced.html     # Main game implementation
├── server.js                   # Node.js server
├── package.json                # Dependencies and scripts
├── AGENT.MD                    # Project documentation
└── README.md                   # This file
```

## Mobile Support

The game is optimized for mobile devices with touch controls:
- On mobile devices, touch controls appear at the bottom of the screen
- Use the up/down buttons to move your paddle
- The game automatically detects mobile devices and switches to touch mode
- All existing features work on mobile including boost, speed display, and win detection

### Testing Mobile Controls
To test mobile controls on desktop:
1. Open browser developer tools
2. Enable device toolbar (usually Ctrl+Shift+M or Cmd+Shift+M)
3. Select a mobile device or use responsive mode
4. The touch controls should appear at the bottom of the screen

## License

MIT