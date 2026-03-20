#!/bin/bash
set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Starting FinanceGPT Development Environment${NC}"

# Check if .env file exists
if [ ! -f .env ]; then
    echo "Creating .env file from .env.example..."
    cp .env.example .env
    echo "⚠️  Please update .env with your API keys"
fi

# Function to open a new terminal tab/window
open_terminal() {
    local service=$1
    local command=$2
    echo -e "${BLUE}Opening ${service}...${NC}"
    osascript -e "tell app \"Terminal\"
        do script \"cd $PWD && $command\"
    end tell"
    sleep 1
}

# Kill any existing processes on ports 8000, 3000, 5555
echo "🧹 Cleaning up existing processes..."
lsof -ti:8000 | xargs kill -9 2>/dev/null || true
lsof -ti:3000 | xargs kill -9 2>/dev/null || true
lsof -ti:5555 | xargs kill -9 2>/dev/null || true

# Wait for infrastructure to be ready
echo "⏳ Waiting for infrastructure services (Docker)..."
sleep 5

# Start Backend API
open_terminal "Backend" "cd financegpt_backend && uvicorn main:app --reload --host 0.0.0.0 --port 8000"

# Start Celery Worker
open_terminal "Celery Worker" "cd financegpt_backend && celery -A celery_worker worker --loglevel=info"

# Start Frontend
open_terminal "Frontend" "cd financegpt_web && npm run dev"

echo -e "${GREEN}✅ FinanceGPT Development Environment Started!${NC}"
echo ""
echo "📍 Access Points:"
echo "  🔧 Backend API:    http://localhost:8000"
echo "  📚 API Docs:       http://localhost:8000/docs"
echo "  🌐 Frontend:       http://localhost:3000"
echo "  📊 Celery Flower:  http://localhost:5555"
echo ""
echo "💡 Tips:"
echo "  - Check .env for configuration"
echo "  - Backend logs visible in Terminal tab"
echo "  - Frontend logs visible in Terminal tab"
echo "  - Celery logs visible in Terminal tab"
echo ""
