# Main development script for macOS
# This script handles opening multiple terminal windows for development

#!/bin/bash

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Starting FinanceGPT Development Stack...${NC}\n"

# Check if .env exists
if [ ! -f .env ]; then
    echo "Creating .env file..."
    cp .env.example .env
    echo "Please update .env with your API keys"
fi

# Start Docker services
echo "Starting Docker services..."
docker compose up -d db redis

# Wait for services to be ready
echo "Waiting for services to be ready..."
sleep 5

# Open Terminal tabs
echo "Opening development terminals..."

# Backend API
osascript <<EOF
tell app "System Events" to tell process "Terminal"
    keystroke "t" using command down
end tell
delay 1
tell app "Terminal" to do script "cd '$PWD/financegpt_backend' && source venv/bin/activate && uvicorn main:app --reload" in selected tab of the front window
EOF

# Frontend
osascript <<EOF
tell app "System Events" to tell process "Terminal"
    keystroke "t" using command down
end tell
delay 1
tell app "Terminal" to do script "cd '$PWD/financegpt_web' && npm run dev" in selected tab of the front window
EOF

# Celery Worker
osascript <<EOF
tell app "System Events" to tell process "Terminal"
    keystroke "t" using command down
end tell
delay 1
tell app "Terminal" to do script "cd '$PWD/financegpt_backend' && source venv/bin/activate && celery -A celery_worker worker --loglevel=info" in selected tab of the front window
EOF

echo ""
echo -e "${GREEN}✅ FinanceGPT Development Stack Started!${NC}"
echo ""
echo "Services running:"
echo "  🔧 Backend API:    http://localhost:8000"
echo "  📚 API Docs:       http://localhost:8000/docs"
echo "  🌐 Frontend:       http://localhost:3000"
echo "  📊 Celery Flower:  http://localhost:5555"
echo ""
