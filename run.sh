#!/bin/bash
set -e

# Check if .env file exists
if [ ! -f .env ]; then
    echo "Creating .env file from .env.example..."
    cp .env.example .env
    echo "⚠️  Please update .env with your API keys"
    exit 1
fi

# Check Docker status
if ! docker ps > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker."
    exit 1
fi

echo "Starting FinanceGPT with Docker Compose..."
docker compose -f docker-compose.quickstart.yml up -d

echo "✅ FinanceGPT started!"
echo ""
echo "📍 Access Points:"
echo "  🌐 Frontend: http://localhost:3000"
echo "  🔧 Backend:  http://localhost:8000"
echo "  📚 API Docs: http://localhost:8000/docs"
echo ""
echo "View logs with: docker compose logs -f"
