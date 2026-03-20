#!/bin/bash
# FinanceGPT startup script

set -e

echo "🚀 FinanceGPT Startup"
echo "===================="
echo ""

# Check for required tools
echo "Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed"
    exit 1
fi

if ! command -v docker compose &> /dev/null; then
    echo "❌ Docker Compose is not installed"
    exit 1
fi

# Create .env if it doesn't exist
if [ ! -f .env ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
    echo "⚠️  Please update .env with your API keys"
fi

# Start services
echo "Starting services with Docker Compose..."
echo ""

# Check which compose file to use
if [ "$1" == "quickstart" ]; then
    echo "Using quickstart configuration..."
    docker compose -f docker-compose.quickstart.yml up -d
else
    echo "Using full stack configuration..."
    docker compose up -d --build
fi

echo ""
echo "✅ Services started!"
echo ""
echo "Access points:"
echo "  📍 Frontend:  http://localhost:3000"
echo "  📍 Backend:   http://localhost:8000"
echo "  📍 API Docs:  http://localhost:8000/docs"
echo "  📍 Flower:    http://localhost:5555 (if using full stack)"
echo ""
echo "View logs with: docker compose logs -f"
echo ""
