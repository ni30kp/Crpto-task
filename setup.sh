#!/bin/bash

echo "🚀 Setting up CryptoCart project..."

# Create .env file if it doesn't exist
if [ ! -f backend/.env ]; then
    echo "📝 Creating .env file..."
    cat > backend/.env << EOF
MORALIS_API_KEY=AmWmEH23DnLfakTrbX5O8ostKe0PQLnkgwB5T1GiFSMyy7fvUUsB8hSTv3VIFjTV
PORT=3001
EOF
    echo "✅ .env file created"
else
    echo "ℹ️  .env file already exists"
fi

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd backend
npm install
cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "To start the backend server:"
echo "  cd backend && npm start"
echo ""
echo "To start the frontend (in a new terminal):"
echo "  cd frontend && python3 -m http.server 8000"
echo "  Then open http://localhost:8000 in your browser"
echo ""

