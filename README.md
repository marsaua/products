# Products & Groups API

A Rails 8 API + React (Vite + TypeScript + MUI) application built as a learning project to practice backend development, API design, and system architecture.

---

## Tech Stack

**Backend:** Ruby on Rails 8, SQLite (dev), Devise + JWT, Active Storage, Sidekiq, Redis  
**Frontend:** React 18, TypeScript, Vite, MUI, TanStack React Query  
**External:** Groq LLM API, rswag (Swagger)

---

## Architecture Decisions

### Authentication

Devise with JWT stored in **httpOnly cookies** — protects against XSS attacks compared to localStorage. Vite proxy handles cross-origin cookie sharing between frontend (`:5173`) and backend (`:5000`) in development.

Supports both cookie-based auth (React frontend) and Bearer token (Swagger UI / external clients) via `extract_token` in `ApplicationController`.

### JSON API & Serializers

All endpoints follow **jsonapi-serializer** format (`{ data: [...], meta: {...} }`). Serializers control which fields are exposed — sensitive fields like `password_digest` and `jti` never leave the server.

### AI-Powered Features

Two features powered by **Groq LLM** (free tier, `llama-3.1-8b-instant`):

- **Semantic product search** — sends all product names as context, returns matching IDs as JSON array
- **AI description generation** — on product create, sends name and price to Groq as context, saves generated description back asynchronously without blocking the API response
- **Related products** — for each product, finds 5 most similar by name

Both use regex extraction (`/\[[\d,\s]+\]/`) to handle LLM responses that include explanatory text alongside JSON.

### Background Jobs (Sidekiq)

| Job                             | Trigger                   | Purpose                                     |
| ------------------------------- | ------------------------- | ------------------------------------------- |
| `GenerateProductDescriptionJob` | `after_create` on Product | Generates AI description asynchronously     |
| `GenerateRelatedProductsJob`    | On demand / scheduled     | Finds related products via Groq             |
| `GenerateAllRelatedProductsJob` | sidekiq-cron every hour   | Wrapper — queues above job for all products |

Scheduled via **sidekiq-cron** (`0 * * * *`). Related products are replaced on each run (`destroy_all` + `create`) to stay fresh.

### Caching

**Redis** cache store for product list responses:

```
Without cache: 101ms
With cache:      4ms  (~25x faster)
```

Cache key: `products/page/:page`. Invalidated via ActiveRecord callbacks (`after_create`, `after_update`, `after_destroy`) on the Product model — cache clears automatically when data changes.

### Database Indexing

| Table              | Index                              | Type       | Purpose             |
| ------------------ | ---------------------------------- | ---------- | ------------------- |
| `products`         | `group_id`                         | standard   | foreign key lookups |
| `products`         | `created_at`                       | standard   | ordering            |
| `products`         | `name`                             | standard   | AI search context   |
| `related_products` | `product_id`                       | standard   | fetch related       |
| `related_products` | `related_product_id`               | standard   | reverse lookup      |
| `related_products` | `[product_id, related_product_id]` | **unique** | prevent duplicates  |

### API Documentation

Generated via **rswag** — tests and documentation are the same source. Schema defined in `spec/requests/`, Swagger UI available at `/api-docs`.

Security scheme: `bearerAuth` (HTTP Bearer JWT). Public endpoints (`/signup`, `/login`) explicitly set `security []`.

---

## Key Endpoints

```
POST   /api/v1/users/signup
POST   /api/v1/users/login
DELETE /api/v1/users/logout

GET    /api/v1/groups
GET    /api/v1/products?page=1
GET    /api/v1/products/:id
POST   /api/v1/products
PATCH  /api/v1/products/:id
DELETE /api/v1/products/:id
GET    /api/v1/products/search?query=...
GET    /api/v1/products/:id/related_products
GET    /api/v1/profile
```

---

## Running Locally

```bash
# Backend
bundle install
rails db:migrate
redis-server          # terminal 1
bundle exec sidekiq   # terminal 2
rails s -p 5000       # terminal 3

# Test
rake rswag:specs:swaggerize
bundle exec rspec

# Frontend
npm install
npm run dev

# runs on :5173, proxies /api to :5000

#Rubocop
bundle exec rubocop --auto-correct
```

---

## What I Learned

- Designing RESTful JSON APIs with versioning (`/api/v1/`) and serializers
- JWT authentication patterns and trade-offs (cookie vs header, security implications)
- When to use background jobs vs synchronous processing
- Cache invalidation strategies — harder than caching itself
- Database indexing — composite unique indexes prevent race condition duplicates
- Integrating LLMs into Rails services with prompt engineering and response parsing
