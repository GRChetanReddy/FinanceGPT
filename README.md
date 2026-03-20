# FinanceGPT 💰

<div align="center">

### Your AI-Powered Personal CPA

**Connect bank accounts • Upload tax forms • Get instant insights**

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
[![TypeScript](https://img.shields.io/badge/TypeScript-007ACC?logo=typescript&logoColor=white)](https://www.typescriptlang.org/)
[![Next.js](https://img.shields.io/badge/Next.js-000000?logo=next.js&logoColor=white)](https://nextjs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-009688?logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)](https://www.python.org/)

</div>

---

## 🚀 Quick Start

### Option 1: All-in-One Docker (Easiest)

```bash
cd FinanceGPT

# Copy environment file and add your API keys
cp .env.example .env
# Edit .env with your OPENAI_API_KEY, PLAID_CLIENT_ID, PLAID_SECRET

# Start FinanceGPT
docker compose -f docker-compose.quickstart.yml up -d

# Open http://localhost:3000
```

### Option 2: Local Development

```bash
cd FinanceGPT

# Start infrastructure (PostgreSQL, Redis)
docker compose up -d db redis

# Run the dev script (opens 3 terminal tabs automatically)
chmod +x dev.sh
./dev.sh

# Backend: http://localhost:8000
# Frontend: http://localhost:3000
```

### Option 3: Full Docker Stack

```bash
cd FinanceGPT

# Configure environment
cp .env.example .env

# Build and run all services
docker compose up -d --build

# View logs
docker compose logs -f
```

---

## 📋 Features

- **🏦 Bank Integration** - Connect to 400+ financial institutions via Plaid
- **📄 Document Processing** - Upload and analyze tax forms, W2s, 1099s
- **🤖 AI-Powered Insights** - Get personalized financial recommendations
- **🔐 Privacy First** - All data stays on your machine, optional self-hosting
- **💾 BYO Model** - Use OpenAI, Anthropic, or local Ollama
- **📊 Real-time Sync** - ElectricSQL for instant synchronization

---

## 🔐 Privacy-First Design

| Feature | How It Protects You |
|---------|---------------------|
| **🔒 PII Masking** | SSN and EIN are **masked** before any LLM call. |
| **🏠 Self-Hostable** | Run entirely on your own hardware. |
| **🤖 BYO Model** | Use your own LLM (OpenAI, Anthropic, or local Ollama). |
| **🔐 Local Processing** | Sensitive field extraction happens locally. |
| **🗄️ Your Database** | All data stored in your PostgreSQL instance. |
| **🚫 No Telemetry** | Zero tracking, zero analytics, zero data collection. |

---

## 📁 Project Structure

```
FinanceGPT/
├── financegpt_backend/      # FastAPI backend (Python 3.12+)
│   ├── app/                 # Application logic
│   ├── alembic/             # Database migrations
│   └── main.py              # Entry point
├── financegpt_web/          # Next.js frontend (TypeScript)
│   ├── app/                 # Next.js app directory
│   ├── components/          # React components
│   └── package.json
├── financegpt_browser_extension/  # Browser extension
├── docker-compose.yml       # Full stack
├── docker-compose.quickstart.yml  # Quick start
└── docs/                    # Documentation
```

---

## 🛠️ Tech Stack

### Backend
- **Framework**: FastAPI (Python 3.12+)
- **Database**: PostgreSQL with Alembic migrations
- **Cache**: Redis
- **Task Queue**: Celery
- **Document Processing**: Docling, Unstructured, LLama Cloud
- **AI**: LiteLLM (OpenAI, Anthropic, local models)
- **Real-time Sync**: ElectricSQL
- **Search**: Elasticsearch

### Frontend
- **Framework**: Next.js 15 (TypeScript)
- **UI**: Tailwind CSS, Radix UI
- **AI Chat**: AI SDK React
- **Form**: React Hook Form
- **Database Sync**: ElectricSQL
- **Analytics**: PostHog

---

## ⚙️ Configuration

### Backend Setup

1. Install Python 3.12+
2. Install dependencies:
   ```bash
   cd financegpt_backend
   pip install -r requirements.txt
   ```

3. Set up environment:
   ```bash
   cp .env.example .env
   ```

4. Run migrations:
   ```bash
   alembic upgrade head
   ```

5. Start development server:
   ```bash
   uvicorn main:app --reload
   ```

### Frontend Setup

1. Install Node.js 20+
2. Install dependencies:
   ```bash
   cd financegpt_web
   npm install
   ```

3. Start development server:
   ```bash
   npm run dev
   ```

---

## 🐳 Docker Deployment

### Quick Start (All-in-One)
```bash
docker compose -f docker-compose.quickstart.yml up -d
```

### Full Stack
```bash
docker compose up -d --build
```

---

## 📚 API Documentation

Once the backend is running, visit:
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

---

## 🧪 Testing

### Backend Tests
```bash
cd financegpt_backend
pytest
```

### Frontend Tests
```bash
cd financegpt_web
npm test
```

---

## 📖 Documentation

See the [docs](./docs) folder for detailed guides:
- [Setup Guide](./docs/SETUP.md)
- [API Reference](./docs/API.md)
- [Architecture](./docs/ARCHITECTURE.md)
- [Contributing](./docs/CONTRIBUTING.md)

---

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](./docs/CONTRIBUTING.md) for guidelines.

---

## 📝 License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

---

## ⚠️ Disclaimer

FinanceGPT provides AI-powered financial insights for informational purposes. Always consult with a qualified financial advisor before making financial decisions.

---

## 🙋 Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Check existing documentation
- Join our community discussions

---

