#!/bin/bash
# Stop FinanceGPT services

set -e

echo "Stopping FinanceGPT services..."
docker compose down

echo "✅ Services stopped"
