#!/bin/bash

echo "═══════════════════════════════════════════════════════════════"
echo "  CryptoCart - Comprehensive Requirements Test"
echo "═══════════════════════════════════════════════════════════════"
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PASSED=0
FAILED=0

# Test counter
test_count=0

# Function to run a test
run_test() {
    test_count=$((test_count + 1))
    test_name="$1"
    command="$2"
    expected="$3"
    
    echo "[Test $test_count] $test_name"
    result=$(eval "$command" 2>&1)
    
    if echo "$result" | grep -q "$expected"; then
        echo -e "${GREEN}✅ PASSED${NC}"
        PASSED=$((PASSED + 1))
        return 0
    else
        echo -e "${RED}❌ FAILED${NC}"
        echo "   Expected: $expected"
        echo "   Got: $result"
        FAILED=$((FAILED + 1))
        return 1
    fi
    echo ""
}

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "REQUIREMENT 1: Setup Moralis API with the backend"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if .env file exists
run_test "Check .env file exists" "test -f backend/.env && echo 'exists'" "exists"

# Check if API key is set
run_test "Check Moralis API key in .env" "grep -q 'MORALIS_API_KEY' backend/.env && echo 'found'" "found"

# Check if Moralis SDK is installed
run_test "Check Moralis SDK installed" "cd backend && npm list moralis 2>/dev/null | grep -q 'moralis@'" "moralis"

# Check if Moralis is imported in server.js
run_test "Check Moralis import in server.js" "grep -q 'require.*moralis' backend/server.js && echo 'imported'" "imported"

# Check if Moralis.start() is called
run_test "Check Moralis.start() in server.js" "grep -q 'Moralis.start' backend/server.js && echo 'initialized'" "initialized"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "REQUIREMENT 2: Create an example endpoint in the backend"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if example endpoint exists
run_test "Check /api/balance endpoint exists" "grep -q '/api/balance' backend/server.js && echo 'exists'" "exists"

# Check if endpoint uses Moralis API
run_test "Check endpoint uses Moralis API" "grep -q 'Moralis.EvmApi' backend/server.js && echo 'uses'" "uses"

# Test health endpoint
run_test "Test /health endpoint" "curl -s http://localhost:3001/health | grep -q 'ok'" "ok"

# Test balance endpoint with valid address
run_test "Test /api/balance endpoint (valid address)" "curl -s 'http://localhost:3001/api/balance/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1' | grep -q 'success'" "success"

# Test balance endpoint response structure
run_test "Test balance endpoint response structure" "curl -s 'http://localhost:3001/api/balance/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1' | python3 -c 'import sys, json; data=json.load(sys.stdin); exit(0 if data.get(\"success\") and \"data\" in data else 1)' && echo 'valid'" "valid"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "REQUIREMENT 3: Call the endpoint in the frontend"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if frontend has fetch call
run_test "Check frontend uses fetch()" "grep -q 'fetch(' frontend/app.js && echo 'uses'" "uses"

# Check if frontend calls backend API
run_test "Check frontend calls backend API" "grep -q 'API_BASE_URL' frontend/app.js && echo 'calls'" "calls"

# Check if frontend has console logging
run_test "Check frontend console logging" "grep -q 'console.log.*API Response' frontend/app.js && echo 'logs'" "logs"

# Check if frontend displays response
run_test "Check frontend displays response" "grep -q 'displayResponse' frontend/app.js && echo 'displays'" "displays"

# Check if frontend HTML exists
run_test "Check frontend HTML exists" "test -f frontend/index.html && echo 'exists'" "exists"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "REQUIREMENT 4: Follow Best Practices"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if .env is in .gitignore
run_test "Check .env in .gitignore" "grep -q '\.env' backend/.gitignore && echo 'ignored'" "ignored"

# Check if CORS is configured
run_test "Check CORS configured" "grep -q 'cors()' backend/server.js && echo 'configured'" "configured"

# Check if error handling exists
run_test "Check error handling in backend" "grep -q 'catch.*error' backend/server.js && echo 'handled'" "handled"

# Check if error handling exists in frontend
run_test "Check error handling in frontend" "grep -q 'catch.*error' frontend/app.js && echo 'handled'" "handled"

# Check if console logging exists in backend
run_test "Check backend console logging" "grep -q 'console.log' backend/server.js && echo 'logs'" "logs"

# Check if environment variables are used
run_test "Check environment variables usage" "grep -q 'process.env' backend/server.js && echo 'used'" "used"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "SCREENSHOT READINESS CHECK"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check backend console logs
run_test "Check backend console logs for screenshots" "grep -q 'console.log.*Moralis SDK initialized' backend/server.js && echo 'ready'" "ready"

# Check frontend console logs
run_test "Check frontend console logs for screenshots" "grep -q 'console.log.*API Response' frontend/app.js && echo 'ready'" "ready"

# Test actual API call and show response
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "LIVE API TEST"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "Testing /api/balance endpoint with example address..."
echo ""
RESPONSE=$(curl -s "http://localhost:3001/api/balance/0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045?chain=0x1")
echo "$RESPONSE" | python3 -m json.tool 2>/dev/null || echo "$RESPONSE"
echo ""

if echo "$RESPONSE" | grep -q "success"; then
    echo -e "${GREEN}✅ API endpoint is working correctly!${NC}"
    PASSED=$((PASSED + 1))
else
    echo -e "${RED}❌ API endpoint test failed${NC}"
    FAILED=$((FAILED + 1))
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST SUMMARY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Total Tests: $test_count"
echo -e "${GREEN}Passed: $PASSED${NC}"
echo -e "${RED}Failed: $FAILED${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✅ ALL TESTS PASSED!${NC}"
    echo ""
    echo "📸 Ready for screenshots:"
    echo "   1. Backend console: Check terminal running 'npm start'"
    echo "   2. Frontend console: Open browser DevTools (F12) at http://localhost:8000"
    echo "   3. Frontend UI: http://localhost:8000"
    echo ""
    exit 0
else
    echo -e "${RED}❌ SOME TESTS FAILED${NC}"
    echo "Please review the failed tests above."
    echo ""
    exit 1
fi



