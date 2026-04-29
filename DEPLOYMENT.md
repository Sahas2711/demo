# Inventra Deployment Guide

Inventra can now run as a single Docker image while continuing to use Neon for PostgreSQL.

## What Changed

- Frontend and backend are built into one image
- Nginx serves the React app on port `80`
- Nginx proxies `/api/*` to the Spring Boot app inside the same container
- Neon remains the external database

## Project Structure

```text
inventra/
|-- backend/
|-- frontend/
|-- docker/
|   |-- Dockerfile
|   |-- docker-compose.yml
|   |-- nginx.conf
|   `-- supervisord.conf
`-- DEPLOYMENT.md
```

## Environment Variables

For Render, you can start from `.env.render`. A safe template is also available in `.env.example`.

Set these before running the container:

```env
DB_URL=jdbc:postgresql://<neon-host>/<db>?sslmode=require&channel_binding=require
DB_USERNAME=<db-user>
DB_PASSWORD=<db-password>
JWT_SECRET=<strong-random-secret>
JWT_ACCESS_MINUTES=30
JWT_REFRESH_DAYS=15
AUTH_COOKIE_SECURE=false
AUTH_COOKIE_SAMESITE=Lax
CORS_ALLOWED_ORIGINS=http://localhost
```

## Run With Docker Compose

```bash
docker compose -f docker/docker-compose.yml up --build -d
```

The app will be available at `http://localhost`.

## Build And Push To Docker Hub

```bash
docker build -f docker/Dockerfile -t <dockerhub-username>/inventra:latest .
docker login
docker push <dockerhub-username>/inventra:latest
```

## Notes

- The frontend now uses `/api` by default, so browser requests stay same-origin in Docker
- Do not hardcode Neon credentials in source files; pass them through environment variables
- If you deploy behind HTTPS, set `AUTH_COOKIE_SECURE=true`
