# FinanceGPT API Reference

## Base URL

- Development: `http://localhost:8000`
- Production: `https://api.financegpt.com`

## Authentication

All endpoints (except `/auth/register` and `/auth/login`) require JWT token in headers:

```
Authorization: Bearer <jwt_token>
```

## Response Format

All responses follow this format:

```json
{
  "status": "success|error",
  "data": { ... },
  "error": null|"error_message"
}
```

## Auth Endpoints

### Register User
```
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "username": "username",
  "password": "password123",
  "full_name": "John Doe"
}

Response: 201 Created
{
  "id": 1,
  "email": "user@example.com",
  "username": "username",
  "full_name": "John Doe",
  "created_at": "2026-03-20T10:00:00Z"
}
```

### Login
```
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}

Response: 200 OK
{
  "access_token": "eyJ...",
  "token_type": "bearer",
  "expires_in": 3600
}
```

## Document Endpoints

### Upload Document
```
POST /documents/upload
Content-Type: multipart/form-data

- file: [binary]
- document_type: "tax_form|bank_statement|receipt"

Response: 201 Created
{
  "id": 1,
  "filename": "tax_form_2025.pdf",
  "document_type": "tax_form",
  "processed": false,
  "created_at": "2026-03-20T10:00:00Z"
}
```

### Get Documents
```
GET /documents

Response: 200 OK
{
  "documents": [
    {
      "id": 1,
      "filename": "tax_form_2025.pdf",
      "document_type": "tax_form",
      "processed": true,
      "extracted_text": "...",
      "created_at": "2026-03-20T10:00:00Z"
    }
  ]
}
```

### Get Document Details
```
GET /documents/{id}

Response: 200 OK
{
  "id": 1,
  "filename": "tax_form_2025.pdf",
  "file_path": "documents/user_1/...",
  "document_type": "tax_form",
  "extracted_text": "...",
  "processed": true,
  "created_at": "2026-03-20T10:00:00Z"
}
```

### Delete Document
```
DELETE /documents/{id}

Response: 204 No Content
```

## Bank Account Endpoints

### Link Account
```
POST /accounts/link
Content-Type: application/json

{
  "plaid_account_id": "...",
  "account_name": "Checking",
  "institution_name": "Bank of America"
}

Response: 201 Created
{
  "id": 1,
  "account_name": "Checking",
  "institution_name": "Bank of America",
  "balance": 5000.00,
  "created_at": "2026-03-20T10:00:00Z"
}
```

### Get Accounts
```
GET /accounts

Response: 200 OK
{
  "accounts": [
    {
      "id": 1,
      "account_name": "Checking",
      "institution_name": "Bank of America",
      "balance": 5000.00,
      "created_at": "2026-03-20T10:00:00Z"
    }
  ]
}
```

### Get Transactions
```
GET /accounts/{account_id}/transactions?start_date=2026-01-01&end_date=2026-03-20

Response: 200 OK
{
  "transactions": [
    {
      "id": 1,
      "amount": -25.50,
      "description": "Starbucks Coffee #123",
      "category": "Coffee Shops",
      "transaction_date": "2026-03-20T08:30:00Z",
      "created_at": "2026-03-20T10:00:00Z"
    }
  ]
}
```

## Insight Endpoints

### Get Insights
```
GET /insights?category=spending

Response: 200 OK
{
  "insights": [
    {
      "id": 1,
      "title": "High Coffee Spending",
      "content": "Your coffee spending increased by 25% this month...",
      "category": "spending",
      "confidence": 0.95,
      "created_at": "2026-03-20T10:00:00Z"
    }
  ]
}
```

### Ask Question
```
POST /insights/ask
Content-Type: application/json

{
  "question": "How much did I spend on groceries last month?"
}

Response: 200 OK
{
  "answer": "You spent approximately $250 on groceries...",
  "confidence": 0.87,
  "sources": [1, 2, 3]
}
```

## Error Codes

| Code | Meaning |
|------|---------|
| 400 | Bad Request - Invalid input |
| 401 | Unauthorized - Missing/invalid token |
| 403 | Forbidden - Insufficient permissions |
| 404 | Not Found - Resource doesn't exist |
| 409 | Conflict - Duplicate entry |
| 500 | Internal Server Error |
| 503 | Service Unavailable |

## Rate Limiting

- Rate limit: 100 requests per minute
- Rate limit headers in response:
  - `X-RateLimit-Limit`
  - `X-RateLimit-Remaining`
  - `X-RateLimit-Reset`

## Pagination

List endpoints support pagination:

```
GET /documents?page=1&limit=20

Response:
{
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "pages": 5
  }
}
```
