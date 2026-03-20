# FinanceGPT Setup Guide

## Prerequisites

- **Node.js**: 20+ (for frontend)
- **Python**: 3.12+ (for backend)
- **Docker**: Latest version (for containerized deployment)
- **Git**: For version control

## Development Setup

### 1. Backend Setup

```bash
cd financegpt_backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -e ".[dev]"

# Set up environment
cp .env.example .env
# Edit .env with your API keys

# Create database tables
alembic upgrade head

# Start development server
uvicorn main:app --reload
```

### 2. Frontend Setup

```bash
cd financegpt_web

# Install dependencies
npm install

# Set up environment
cp .env.example .env
# Edit .env with your configuration

# Start development server
npm run dev
```

### 3. Database Setup

```bash
# Start PostgreSQL (using Docker)
docker run -d \
  -e POSTGRES_USER=financegpt \
  -e POSTGRES_PASSWORD=financegpt_password \
  -e POSTGRES_DB=financegpt \
  -p 5432:5432 \
  postgres:16-alpine

# Start Redis (using Docker)
docker run -d \
  -p 6379:6379 \
  redis:7-alpine
```

## Docker Deployment

### Quick Start (All-in-One)

```bash
docker compose -f docker-compose.quickstart.yml up -d
```

Visit `http://localhost:3000`

### Full Development Stack

```bash
docker compose up -d --build
```

## Environment Variables

### Backend (.env)

- `DATABASE_URL`: PostgreSQL connection string
- `REDIS_URL`: Redis connection URL
- `OPENAI_API_KEY`: OpenAI API key
- `PLAID_CLIENT_ID`: Plaid client ID
- `PLAID_SECRET`: Plaid secret key
- `JWT_SECRET_KEY`: JWT secret for authentication

### Frontend (.env.local)

- `NEXT_PUBLIC_API_URL`: Backend API URL
- `NEXT_PUBLIC_APP_URL`: Frontend application URL
- `NEXT_PUBLIC_PLAID_CLIENT_ID`: Plaid client ID

## API Documentation

Backend API docs available at: `http://localhost:8000/docs`

## Common Commands

### Backend
- Run tests: `pytest`
- Format code: `black .`
- Lint: `ruff check .`
- Type check: `mypy app/`

### Frontend
- Build: `npm run build`
- Lint: `npm run lint`
- Type check: `npm run type-check`
- Test: `npm test`

## Troubleshooting

### Database Connection Error
```bash
# Check if PostgreSQL is running
docker ps | grep postgres

# View logs
docker logs <postgres_container_id>
```

### Port Already in Use
```bash
# Kill process on port 8000
lsof -ti:8000 | xargs kill -9

# Kill process on port 3000
lsof -ti:3000 | xargs kill -9
```

### Module Not Found
```bash
# Reinstall dependencies
pip install -e ".[dev]"  # Backend
npm install              # Frontend
```

## Next Steps

1. Review the [API Reference](./API.md)
2. Check the [Architecture Guide](./ARCHITECTURE.md)
3. Read the [Contributing Guide](./CONTRIBUTING.md)
