# Docker usage

This repo includes a simple PHP-FPM + Nginx + MySQL docker-compose setup.

## Prereqs
- Docker + Docker Compose v2

## Commands

### 1) Build and start
```bash
docker compose up -d --build
```

App will be available at:
- http://localhost:8080

### 2) Install PHP dependencies (creates vendor/)
```bash
docker compose exec app composer install
```

### 3) Setup env + app key
```bash
# If you haven't created .env yet:
cp .env.example .env

docker compose exec app php artisan key:generate
```

### 4) Database migrations
```bash
docker compose exec app php artisan migrate
```

### 5) Logs / stop
```bash
docker compose logs -f
docker compose down
```

## Notes
- MySQL is exposed on host port 3307 (container 3306).
- Source code is bind-mounted, so edits reflect instantly.
