#!/bin/bash

# Test script to verify all endpoints are working
# This helps ensure requirements are met before taking screenshots

echo "🧪 Testing CryptoCart API Endpoints..."
echo ""

# Test health endpoint
echo "1. Testing /health endpoint..."
HEALTH_RESPONSE=$(curl -s http://localhost:3001/health)
if echo "$HEALTH_RESPONSE" | grep -q "ok"; then
    echo "   ✅ Health check passed"
else
    echo "   ❌ Health check failed"
    exit 1
fi
echo ""

# Test balance endpoint with example address
echo "2. Testing /api/balance/:address endpoint..."
BALANCE_RESPONSE=$(curl -s "http://localhost:3001/api/balance/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1")
if echo "$BALANCE_RESPONSE" | grep -q "success"; then
    echo "   ✅ Balance endpoint working"
    echo "   Response preview:"
    echo "$BALANCE_RESPONSE" | python3 -m json.tool | head -10
else
    echo "   ❌ Balance endpoint failed"
    echo "   Response: $BALANCE_RESPONSE"
fi
echo ""

# Test tokens endpoint
echo "3. Testing /api/tokens/:address endpoint..."
TOKENS_RESPONSE=$(curl -s "http://localhost:3001/api/tokens/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1")
if echo "$TOKENS_RESPONSE" | grep -q "success"; then
    echo "   ✅ Tokens endpoint working"
else
    echo "   ⚠️  Tokens endpoint response (may be empty for some addresses)"
fi
echo ""

# Test NFTs endpoint
echo "4. Testing /api/nfts/:address endpoint..."
NFTS_RESPONSE=$(curl -s "http://localhost:3001/api/nfts/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1")
if echo "$NFTS_RESPONSE" | grep -q "success"; then
    echo "   ✅ NFTs endpoint working"
else
    echo "   ⚠️  NFTs endpoint response (may be empty for some addresses)"
fi
echo ""

echo "✅ All endpoint tests completed!"
echo ""
echo "📸 Ready for screenshots:"
echo "   - Backend console: Check terminal running 'npm start'"
echo "   - Frontend console: Open browser DevTools (F12)"
echo "   - Frontend UI: http://localhost:8000"

