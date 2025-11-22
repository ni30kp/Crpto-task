# CryptoCart - Moralis API Integration

This project demonstrates the integration of Moralis API with a Node.js/Express backend and a frontend application.

## Project Structure

```
crypto-cart/
├── backend/
│   ├── server.js          # Express server with Moralis integration
│   ├── package.json       # Backend dependencies
│   ├── .env              # Environment variables (Moralis API key)
│   └── .gitignore        # Git ignore file
├── frontend/
│   ├── index.html        # Frontend HTML
│   └── app.js           # Frontend JavaScript
└── README.md            # This file
```

## Features

- ✅ Moralis SDK integration with backend
- ✅ Example endpoints for blockchain data:
  - Native balance retrieval
  - Token balances
  - NFT balances
- ✅ Modern, responsive frontend UI
- ✅ Error handling and validation
- ✅ Best practices implementation

## Setup Instructions

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. The `.env` file is already configured with the Moralis API key. If you need to update it:
```bash
MORALIS_API_KEY=AmWmEH23DnLfakTrbX5O8ostKe0PQLnkgwB5T1GiFSMyy7fvUUsB8hSTv3VIFjTV
PORT=3001
```

4. Start the backend server:
```bash
npm start
```

For development with auto-reload:
```bash
npm run dev
```

The backend will start on `http://localhost:3001`

### Frontend Setup

1. The frontend is a static HTML/JavaScript application. You can open it directly in a browser, but for best results, use a local server:

**Option 1: Using Python (if installed)**
```bash
cd frontend
python3 -m http.server 8000
```

**Option 2: Using Node.js http-server**
```bash
npm install -g http-server
cd frontend
http-server -p 8000
```

**Option 3: Using VS Code Live Server extension**
- Install the "Live Server" extension
- Right-click on `index.html` and select "Open with Live Server"

2. Open your browser and navigate to:
```
http://localhost:8000
```

## API Endpoints

### Health Check
```
GET /health
```
Returns server status.

### Get Native Balance
```
GET /api/balance/:address?chain=0x1
```
Returns the native (ETH) balance for an Ethereum address.

**Chain Parameter:** Use chain ID in hex format (e.g., `0x1` for Ethereum mainnet) or as a number (e.g., `1`).

**Example:**
```
GET /api/balance/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1
```

### Get Token Balances
```
GET /api/tokens/:address?chain=0x1
```
Returns all token balances for an Ethereum address.

**Example:**
```
GET /api/tokens/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1
```

### Get NFT Balances
```
GET /api/nfts/:address?chain=0x1
```
Returns NFT balances for an Ethereum address.

**Example:**
```
GET /api/nfts/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1
```

## Testing

1. Start the backend server (see Backend Setup)
2. Open the frontend in a browser (see Frontend Setup)
3. Enter an Ethereum address (or use the example addresses provided)
4. Click the respective buttons to test each endpoint
5. Check the browser console (F12) for frontend logs
6. Check the terminal where the backend is running for server logs

## Example Addresses

- `0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045` - Vitalik Buterin
- `0x742d35Cc6634C0532925a3b844Bc9e7595f0bEb` - Binance

## Best Practices Implemented

1. **Security**
   - API key stored in environment variables (`.env`)
   - `.env` file excluded from git (via `.gitignore`)
   - Input validation on both frontend and backend

2. **Error Handling**
   - Comprehensive try-catch blocks
   - Meaningful error messages
   - Proper HTTP status codes

3. **Code Organization**
   - Modular structure
   - Clear separation of concerns
   - Well-commented code

4. **User Experience**
   - Loading states
   - Clear error messages
   - Responsive design
   - Input validation feedback

5. **Logging**
   - Console logs for debugging
   - Request/response logging
   - Error logging

## Screenshots

After running the application:

1. **Backend Console**: Should show:
   - Moralis SDK initialization success
   - Server running on port 3001
   - Request logs when endpoints are called

2. **Frontend Console**: Should show:
   - API responses in JSON format
   - Any errors that occur

3. **Frontend UI**: Should display:
   - Response data in formatted JSON
   - Success/error status indicators

## Troubleshooting

### Backend won't start
- Check if port 3001 is already in use
- Verify Node.js version (v14+)
- Ensure all dependencies are installed (`npm install`)

### Frontend can't connect to backend
- Verify backend is running on `http://localhost:3001`
- Check CORS settings (already configured)
- Check browser console for specific error messages

### Moralis API errors
- Verify API key is correct in `.env` file
- Check Moralis dashboard for API usage limits
- Ensure the address format is correct (0x followed by 40 hex characters)

## License

ISC

