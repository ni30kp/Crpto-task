// API Configuration
const API_BASE_URL = 'http://localhost:3001';

// Utility function to display response
function displayResponse(elementId, data, isError = false) {
    const responseDiv = document.getElementById(elementId);
    const statusClass = isError ? 'error' : 'success';
    const statusText = isError ? 'Error' : ' Success';
    
    responseDiv.innerHTML = `
        <div class="status ${statusClass}">${statusText}</div>
        <div class="response-box">${JSON.stringify(data, null, 2)}</div>
    `;
    
    // Log to console for screenshots
    if (isError) {
        console.error('API Error:', data);
    } else {
        console.log('API Response:', data);
    }
}

// Utility function to show loading state
function showLoading(elementId) {
    const responseDiv = document.getElementById(elementId);
    responseDiv.innerHTML = `
        <div class="status">⏳ Loading...</div>
        <div class="response-box">Fetching data from backend...</div>
    `;
}

// Fetch native balance
async function fetchBalance() {
    const address = document.getElementById('balanceAddress').value.trim();
    
    if (!address) {
        displayResponse('balanceResponse', { error: 'Please enter an Ethereum address' }, true);
        return;
    }
    
    showLoading('balanceResponse');
    
    try {
        // URL encode the address to handle any special characters
        const encodedAddress = encodeURIComponent(address);
        const response = await fetch(`${API_BASE_URL}/api/balance/${encodedAddress}?chain=0x1`);
        const data = await response.json();
        
        if (response.ok && data.success) {
            displayResponse('balanceResponse', data);
        } else {
            displayResponse('balanceResponse', data, true);
        }
    } catch (error) {
        console.error('Error fetching balance:', error);
        displayResponse('balanceResponse', {
            error: 'Failed to connect to backend',
            message: error.message,
            details: 'Make sure the backend server is running on http://localhost:3001'
        }, true);
    }
}

// Fetch token balances
async function fetchTokens() {
    const address = document.getElementById('tokenAddress').value.trim();
    
    if (!address) {
        displayResponse('tokenResponse', { error: 'Please enter an Ethereum address' }, true);
        return;
    }
    
    showLoading('tokenResponse');
    
    try {
        // URL encode the address to handle any special characters
        const encodedAddress = encodeURIComponent(address);
        const response = await fetch(`${API_BASE_URL}/api/tokens/${encodedAddress}?chain=0x1`);
        const data = await response.json();
        
        if (response.ok && data.success) {
            displayResponse('tokenResponse', data);
        } else {
            displayResponse('tokenResponse', data, true);
        }
    } catch (error) {
        console.error('Error fetching tokens:', error);
        displayResponse('tokenResponse', {
            error: 'Failed to connect to backend',
            message: error.message,
            details: 'Make sure the backend server is running on http://localhost:3001'
        }, true);
    }
}

// Fetch NFT balances
async function fetchNFTs() {
    const address = document.getElementById('nftAddress').value.trim();
    
    if (!address) {
        displayResponse('nftResponse', { error: 'Please enter an Ethereum address' }, true);
        return;
    }
    
    showLoading('nftResponse');
    
    try {
        // URL encode the address to handle any special characters
        const encodedAddress = encodeURIComponent(address);
        const response = await fetch(`${API_BASE_URL}/api/nfts/${encodedAddress}?chain=0x1`);
        const data = await response.json();
        
        if (response.ok && data.success) {
            displayResponse('nftResponse', data);
        } else {
            displayResponse('nftResponse', data, true);
        }
    } catch (error) {
        console.error('Error fetching NFTs:', error);
        displayResponse('nftResponse', {
            error: 'Failed to connect to backend',
            message: error.message,
            details: 'Make sure the backend server is running on http://localhost:3001'
        }, true);
    }
}

// Allow Enter key to trigger actions
document.addEventListener('DOMContentLoaded', () => {
    document.getElementById('balanceAddress').addEventListener('keypress', (e) => {
        if (e.key === 'Enter') fetchBalance();
    });
    
    document.getElementById('tokenAddress').addEventListener('keypress', (e) => {
        if (e.key === 'Enter') fetchTokens();
    });
    
    document.getElementById('nftAddress').addEventListener('keypress', (e) => {
        if (e.key === 'Enter') fetchNFTs();
    });
    
    console.log('CryptoCart Frontend initialized');
    console.log('Backend API URL:', API_BASE_URL);
});

