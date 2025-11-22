const express = require('express');
const cors = require('cors');
const Moralis = require('moralis').default;
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(express.json());

// Initialize Moralis
async function startMoralis() {
  try {
    await Moralis.start({
      apiKey: process.env.MORALIS_API_KEY,
    });
    console.log(' Moralis SDK initialized successfully');
  } catch (error) {
    console.error(' Error initializing Moralis:', error);
    process.exit(1);
  }
}

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ 
    status: 'ok', 
    message: 'CryptoCart backend is running',
    timestamp: new Date().toISOString()
  });
});

// Example endpoint: Get native balance of an Ethereum address
app.get('/api/balance/:address', async (req, res) => {
  // Decode the address from URL encoding
  const address = decodeURIComponent(req.params.address);
  // Default to Ethereum mainnet (0x1) - can also use '1' as number
  const { chain = '0x1' } = req.query;

  try {
    console.log(`Fetching balance for address: ${address} on chain: ${chain}`);
    
    const nativeBalance = await Moralis.EvmApi.balance.getNativeBalance({
      address,
      chain,
    });

    const result = {
      address,
      chain,
      balance: nativeBalance.result.balance.ether,
      balanceWei: nativeBalance.result.balance.wei,
      timestamp: new Date().toISOString()
    };

    console.log(`Balance retrieved successfully:`, result);
    
    res.json({
      success: true,
      data: result
    });
  } catch (error) {
    console.error('Error fetching balance:', error);
    
    // Extract more detailed error information from Moralis
    let errorMessage = error.message || 'Failed to fetch balance';
    let errorDetails = error.details || 'Unknown error';
    let statusCode = error.status || error.statusCode || 500;
    
    // Try to extract Moralis-specific error details
    if (error.response?.data) {
      errorDetails = error.response.data.message || error.response.data.error || errorDetails;
      statusCode = error.response.status || statusCode;
    }
    
    // Check for common address validation errors
    if (errorMessage.includes('Invalid') || errorMessage.includes('address')) {
      errorMessage = 'Invalid Ethereum address format';
      errorDetails = 'Please ensure the address is a valid 42-character Ethereum address (0x followed by 40 hexadecimal characters)';
    }
    
    res.status(statusCode).json({
      success: false,
      error: errorMessage,
      details: errorDetails,
      address: address,
      hint: 'Make sure the address is a valid Ethereum address format (0x followed by 40 hex characters)'
    });
  }
});

// Example endpoint: Get token balances for an address
app.get('/api/tokens/:address', async (req, res) => {
  // Decode the address from URL encoding
  const address = decodeURIComponent(req.params.address);
  // Default to Ethereum mainnet (0x1) - can also use '1' as number
  const { chain = '0x1' } = req.query;

  try {
    console.log(`Fetching token balances for address: ${address} on chain: ${chain}`);
    
    const tokenBalances = await Moralis.EvmApi.token.getWalletTokenBalances({
      address,
      chain,
    });

    const result = {
      address,
      chain,
      tokens: tokenBalances.result,
      count: tokenBalances.result.length,
      timestamp: new Date().toISOString()
    };

    console.log(`Token balances retrieved successfully. Count: ${result.count}`);
    
    res.json({
      success: true,
      data: result
    });
  } catch (error) {
    console.error('Error fetching token balances:', error);
    
    // Extract more detailed error information from Moralis
    let errorMessage = error.message || 'Failed to fetch token balances';
    let errorDetails = error.details || 'Unknown error';
    let statusCode = error.status || error.statusCode || 500;
    
    // Try to extract Moralis-specific error details
    if (error.response?.data) {
      errorDetails = error.response.data.message || error.response.data.error || errorDetails;
      statusCode = error.response.status || statusCode;
    }
    
    // Check for common address validation errors
    if (errorMessage.includes('Invalid') || errorMessage.includes('address')) {
      errorMessage = 'Invalid Ethereum address format';
      errorDetails = 'Please ensure the address is a valid 42-character Ethereum address (0x followed by 40 hexadecimal characters)';
    }
    
    res.status(statusCode).json({
      success: false,
      error: errorMessage,
      details: errorDetails,
      address: address,
      hint: 'Make sure the address is a valid Ethereum address format (0x followed by 40 hex characters)'
    });
  }
});

// Example endpoint: Get NFT balances for an address
app.get('/api/nfts/:address', async (req, res) => {
  // Decode the address from URL encoding
  const address = decodeURIComponent(req.params.address);
  // Default to Ethereum mainnet (0x1) - can also use '1' as number
  const { chain = '0x1' } = req.query;

  try {
    console.log(`Fetching NFT balances for address: ${address} on chain: ${chain}`);
    
    const nftBalances = await Moralis.EvmApi.nft.getWalletNFTs({
      address,
      chain,
      limit: 10,
    });

    const result = {
      address,
      chain,
      nfts: nftBalances.result,
      count: nftBalances.result.length,
      timestamp: new Date().toISOString()
    };

    console.log(`NFT balances retrieved successfully. Count: ${result.count}`);
    
    res.json({
      success: true,
      data: result
    });
  } catch (error) {
    console.error('Error fetching NFT balances:', error);
    
    // Extract more detailed error information from Moralis
    let errorMessage = error.message || 'Failed to fetch NFT balances';
    let errorDetails = error.details || 'Unknown error';
    let statusCode = error.status || error.statusCode || 500;
    
    // Try to extract Moralis-specific error details
    if (error.response?.data) {
      errorDetails = error.response.data.message || error.response.data.error || errorDetails;
      statusCode = error.response.status || statusCode;
    }
    
    // Check for common address validation errors
    if (errorMessage.includes('Invalid') || errorMessage.includes('address')) {
      errorMessage = 'Invalid Ethereum address format';
      errorDetails = 'Please ensure the address is a valid 42-character Ethereum address (0x followed by 40 hexadecimal characters)';
    }
    
    res.status(statusCode).json({
      success: false,
      error: errorMessage,
      details: errorDetails,
      address: address,
      hint: 'Make sure the address is a valid Ethereum address format (0x followed by 40 hex characters)'
    });
  }
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Unhandled error:', err);
  res.status(500).json({
    success: false,
    error: 'Internal server error',
    message: err.message
  });
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({
    success: false,
    error: 'Endpoint not found',
    path: req.path
  });
});

// Start server
async function startServer() {
  await startMoralis();
  
  app.listen(PORT, () => {
    console.log(` CryptoCart backend server running on http://localhost:${PORT}`);
    console.log(`Available endpoints:`);
    console.log(`   GET /health - Health check`);
    console.log(`   GET /api/balance/:address - Get native balance`);
    console.log(`   GET /api/tokens/:address - Get token balances`);
    console.log(`   GET /api/nfts/:address - Get NFT balances`);
  });
}

startServer().catch(console.error);

