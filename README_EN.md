# EasyRedirect 🚀

A lightweight, self-hosted dynamic redirect engine and short-link management platform with a web dashboard, designed specifically to solve the pain point of "frequently modifying Nginx 301/302 redirect configurations".

No need to modify your config file and run `nginx -s reload` every time you add a new forward. Just configure it instantly in a beautiful dashboard!

The project is integrated using a **Monorepo (Single Repository)** architecture:
- **`/backend`**: High-performance redirect & API engine implemented in Go (Gin + GORM)
- **`/frontend`**: Modern admin dashboard implemented in Vue 3 + Vite

---

## 🌐 Features

- ⚡ **Painless Redirection**: Supports dynamic 301/302/307 forwards with real-time effect. Say goodbye to manual Nginx rule maintenance.
- 🔗 **Semantic Short Links / Aliases**: Supports customized paths (e.g., `/blog-1`) for vanity URLs and brand link forwarding.
- 📊 **Access Statistics**: Real-time tracking and visual display of page views (PV) and unique visitors (UV) for each redirect.
- ⚙️ **Status & Filter Management**: Enable/disable forwards with one click, search with fast pagination.
- 🚀 **Redis Cache Acceleration**: Leverages caching to minimize database queries and provide millisecond-level redirect responses.
- 🌍 **Internationalization (i18n)**: Out-of-the-box multi-language support for both frontend and backend.

---

## 📂 Directory Structure

```text
easy-redirect/
├── backend/            # Go backend source code
├── frontend/           # Vue 3 frontend source code
├── docs/               # Deployment and configuration guides
└── README.md           # This document
```

---

## 🛠️ Tech Stack & Environment

### Backend Dependencies
- **Go 1.18+**
- **MySQL 5.7+ / 8.0+** (Stores redirect rules and statistics)
- **Redis 6.0+** (Cache acceleration and UV calculation)

### Frontend Dependencies
- **Node.js 16+**
- **npm 7+ / pnpm / yarn**

| Tier | Library / Framework | Purpose |
| :--- | :--- | :--- |
| **Backend** | Gin | Web Framework |
| | GORM | ORM Database Operations |
| | Zap | High-performance Logging Library |
| | Cron | Scheduled Cron Jobs |
| **Frontend** | Vue 3 + Vite | Frontend Framework & Build Tool |
| | Element Plus | Component Library |
| | Pinia | State Management |

---

## 🚀 Backend Development & Deployment (Go)

### 1. Local Development

Navigate to the backend directory and run:
```shell
cd backend

# Tidy up and install dependencies
go mod tidy

# Run the service (defaults to http://localhost:8080)
go run cmd/app/main.go
```

### 2. Production Deployment & Build

#### Step 1: Configure Environment Variables
```shell
# Production config file path
export EASY_REDIRECT_CONFIG_PATH=/easy-redirect/backend/config.yaml

# Production i18n file path
export EASY_REDIRECT_I18N_PATH=/easy-redirect/backend/i18n
```

#### Step 2: Build the Binary
Compile the project from the `backend/cmd/app/` directory according to your target deployment platform:

* **Linux (AMD64)**:
  ```shell
  GOOS=linux GOARCH=amd64 go build -o easy-redirect-app
  ```
* **macOS (Apple Silicon)**:
  ```shell
  GOOS=darwin GOARCH=arm64 go build -o easy-redirect-app
  ```
* **Windows (PowerShell)**:
  ```shell
  $env:GOOS = "linux"; $env:GOARCH = "amd64"; go build -o easy-redirect-app
  ```

#### Step 3: Start the Service
```shell
./easy-redirect-app
```

---

## 🚀 Frontend Development & Build (Vue 3)

### 1. Local Development

Navigate to the frontend directory and run:
```shell
cd frontend

# Install dependencies
npm install

# Start development server (defaults to http://localhost:5173)
npm run dev
```

### 2. Code Linting & Type Checking
```shell
# Type check
npm run type-check

# Code formatting and linting
npm run lint
```

### 3. Production Build
```shell
cd frontend
npm run build
```
Once the build is complete, the static assets will be generated in `frontend/dist/` for Nginx hosting.

---

## ⚡ Quick Docker Deployment (Recommended)

The project fully supports one-click containerized deployment via Docker Compose. Using a containerized reverse proxy (Nginx), the frontend static pages (Port 80), backend service (Port 8080), database, and cache will be automatically interconnected and run seamlessly.

### Prerequisites
- [Docker](https://www.docker.com/) and [Docker Compose](https://docs.docker.com/compose/) must be installed on your local machine.

### 1. Quick Start

Run the following command directly in the project root directory:

```shell
docker compose up -d
```

## 🌍 Nginx Deployment

For production deployments, we highly recommend using Nginx to serve the frontend static assets and proxy dynamic redirect requests to the Go backend.

For a complete Nginx configuration template, please refer to: 👉 `docs/nginx-example.conf`

---

## 📝 License

[MIT License](LICENSE)

📬 **Contact**: For any questions or suggestions, please open an Issue or contact the project maintainers.