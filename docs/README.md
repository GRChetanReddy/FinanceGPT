# FinanceGPT Development

This is the main development guide for FinanceGPT.

## Quick Links

- [Setup Guide](./SETUP.md) - Get started with development
- [API Reference](./API.md) - Learn the API endpoints
- [Architecture Guide](./ARCHITECTURE.md) - Understand the system design
- [Contributing Guide](./CONTRIBUTING.md) - How to contribute

## Project Overview

FinanceGPT is an AI-powered personal CPA that helps users manage their finances intelligently. It combines:

- **Bank Data Integration**: Connect with 400+ financial institutions via Plaid
- **Document Processing**: Upload and analyze tax forms, receipts, and financial documents
- **AI Insights**: Powered by OpenAI/Anthropic, Ollama for local deployment
- **Privacy First**: Local processing, optional self-hosting, no telemetry

## Key Features

### 1. Bank Account Linking
- Secure connection through Plaid
- Multi-account support
- Real-time transaction sync
- Automatic categorization

### 2. Document Management
- PDF, image, and document upload
- OCR and text extraction
- Smart field detection
- Historical document storage

### 3. AI Assistant
- Chat-based financial coaching
- Tax optimization suggestions
- Expense analysis and budgeting
- Goal tracking and planning

### 4. Privacy & Security
- PII masking before LLM processing
- Encrypted database storage
- Self-hosting capability
- GDPR compliant

## Technology Stack

### Frontend
- Next.js 15 with Turbopack
- React 19
- TypeScript
- Tailwind CSS
- Real-time sync with ElectricSQL

### Backend
- FastAPI with async support
- PostgreSQL database
- Redis cache/queue
- Celery for background tasks
- LiteLLM for LLM integration

### DevOps
- Docker & Docker Compose
- GitHub Actions for CI/CD
- Kubernetes ready

## Common Tasks

### Development

```bash
# Install dependencies
npm install              # Frontend
pip install -e .         # Backend

# Start development
npm run dev              # Frontend on :3000
uvicorn main:app --reload  # Backend on :8000

# Format code
npm run format:fix       # Frontend
black .                  # Backend
```

### Testing

```bash
# Frontend tests
npm test

# Backend tests
pytest
```

### Database

```bash
# Migrations
alembic upgrade head     # Backend

# Reset database
docker compose down -v
docker compose up db
```

## File Structure Overview

```
FinanceGPT/
├── financegpt_backend/    # Python FastAPI backend
├── financegpt_web/       # Next.js React frontend
├── financegpt_browser_extension/  # Chrome extension
├── docs/                 # Documentation
├── docker-compose.yml    # Full stack
├── docker-compose.quickstart.yml  # Quick start
└── README.md            # Project overview
```

## Getting Help

- Check the relevant documentation file
- Open a GitHub issue
- Review existing code examples
- Join the community discussions

## Next Steps

1. **Setup**: Follow the [Setup Guide](./SETUP.md)
2. **Explore**: Check the [Architecture Guide](./ARCHITECTURE.md)
3. **Develop**: Read API/component docs
4. **Contribute**: See [Contributing Guide](./CONTRIBUTING.md)

---

Happy coding! 🚀
