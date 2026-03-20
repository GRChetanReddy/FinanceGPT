# FinanceGPT Architecture

## System Overview

```
┌─────────────────────────────────────────────────────┐
│                                                     │
│         Browser Extension (Manifest V3)             │
│                                                     │
└────────────────────┬────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────┐
│                                                     │
│       Next.js Frontend (React/TypeScript)          │
│     ✓ Responsive UI                                 │
│     ✓ Real-time Sync (ElectricSQL)                 │
│     ✓ AI Chat Interface                             │
│                                                     │
└────────────────────┬────────────────────────────────┘
                     │
                     │ HTTP/WebSocket
                     │
┌────────────────────▼────────────────────────────────┐
│                                                     │
│       FastAPI Backend (Python 3.12)                │
│     ✓ REST API                                      │
│     ✓ WebSocket Support                            │
│     ✓ Authentication (JWT)                          │
│     ✓ LLM Integration                               │
│                                                     │
└────────────────────┬────────────────────────────────┘
                     │
       ┌─────────────┼─────────────┐
       │             │             │
       ▼             ▼             ▼
   PostgreSQL    Redis        Elasticsearch
    Database    Cache/Queue      Search
```

## Component Architecture

### Frontend (Next.js)

```
financegpt_web/
├── app/
│   ├── page.tsx              # Landing page
│   ├── layout.tsx            # Root layout
│   └── (routes)/             # Route groups
│       ├── dashboard/        # Dashboard pages
│       ├── documents/        # Document management
│       └── profile/          # User profile
├── components/
│   ├── header.tsx            # Navigation
│   ├── footer.tsx            # Footer
│   └── ui/                   # Reusable components
├── lib/
│   ├── api.ts               # API client
│   ├── auth.ts              # Auth utilities
│   └── types.ts             # TypeScript types
└── public/                  # Static assets
```

### Backend (FastAPI)

```
financegpt_backend/
├── app/
│   ├── models.py            # SQLAlchemy models
│   ├── schemas.py           # Pydantic schemas
│   ├── database.py          # Database config
│   ├── routes.py            # API endpoints
│   └── utils.py             # Utility functions
├── main.py                  # Application factory
├── celery_worker.py         # Celery tasks
├── alembic/                 # Database migrations
└── tests/                   # Test suites
```

### Browser Extension

```
financegpt_browser_extension/
├── manifest.json            # Extension config
├── popup.html              # Popup UI
├── popup.js                # Popup logic
├── background.js           # Service worker
└── content.js              # Content script
```

## Data Flow

### Authentication Flow

1. User submits credentials
2. Frontend sends to `/auth/login`
3. Backend validates and returns JWT
4. Frontend stores token in localStorage
5. Subsequent requests include token in headers

### Document Processing Flow

1. User uploads document
2. Frontend sends to `/documents/upload`
3. Backend stores file and queues processing task
4. Celery worker processes document
5. Backend sends updates via WebSocket
6. Frontend displays extracted data and insights

### Bank Account Integration Flow

1. User initiates Plaid link
2. Plaid returns account tokens
3. Frontend sends to `/accounts/link`
4. Backend stores encrypted tokens
5. Backend fetches transactions periodically
6. Transactions stored and categorized
7. Frontend displays dashboard with insights

## Key Technologies

### Frontend
- **Next.js 15**: Full-stack React framework with Turbopack
- **TypeScript**: Type-safe development
- **Tailwind CSS**: Utility-first styling
- **React Hook Form**: Form management
- **SWR/TanStack Query**: Data fetching and caching

### Backend
- **FastAPI**: Modern async API framework
- **SQLAlchemy**: ORM with async support
- **Celery**: Distributed task queue
- **Pydantic**: Data validation
- **LiteLLM**: LLM integration framework

### Infrastructure
- **PostgreSQL**: Primary data store
- **Redis**: Cache and message broker
- **Elasticsearch**: Full-text search
- **Docker**: Containerization

## API Endpoints

### Authentication
- `POST /auth/register` - Register new user
- `POST /auth/login` - Login with credentials
- `POST /auth/logout` - Logout
- `POST /auth/refresh` - Refresh JWT token

### Users
- `GET /users/{id}` - Get user profile
- `PUT /users/{id}` - Update user profile
- `GET /users/{id}/documents` - List user documents

### Documents
- `POST /documents/upload` - Upload document
- `GET /documents/{id}` - Get document details
- `DELETE /documents/{id}` - Delete document

### Accounts
- `POST /accounts/link` - Link bank account
- `GET /accounts` - List linked accounts
- `DELETE /accounts/{id}` - Unlink account

### Insights
- `GET /insights` - Get AI insights
- `POST /insights/ask` - Ask AI question

## Security Considerations

- PII masking before LLM calls
- Encrypted database fields for sensitive data
- JWT-based authentication
- CORS restrictions
- Rate limiting on API endpoints
- Input validation and sanitization
- Secure password hashing (bcrypt)

## Performance Optimizations

- Database query optimization with indexes
- Redis caching for frequently accessed data
- Async/await for non-blocking operations
- Celery for background task processing
- ElectricSQL for real-time sync
- Frontend code splitting and lazy loading

## Deployment Architecture

### Development
- Docker Compose with separate services
- Auto-reloading on file changes
- Console logging for debugging

### Production
- Kubernetes or Docker Swarm orchestration
- Load balancing with reverse proxy (nginx)
- Separate database backup strategy
- CI/CD pipeline with GitHub Actions
- Monitoring with Prometheus/Grafana
