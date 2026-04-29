# Inventra Docker Deployment

Inventra now ships as a single Docker image:

- Nginx serves the built React frontend on port `80`
- Nginx proxies `/api/*` to the Spring Boot backend on port `8080`
- PostgreSQL stays external, so your Neon database continues to work

## Build

```bash
docker build -f docker/Dockerfile -t <dockerhub-username>/inventra:latest .
```

## Run

```bash
docker run -d ^
  -p 80:80 ^
  -e DB_URL="jdbc:postgresql://<neon-host>/<db>?sslmode=require&channel_binding=require" ^
  -e DB_USERNAME="<db-user>" ^
  -e DB_PASSWORD="<db-password>" ^
  -e JWT_SECRET="<strong-random-secret>" ^
  -e CORS_ALLOWED_ORIGINS="http://localhost" ^
  --name inventra ^
  <dockerhub-username>/inventra:latest
```

## Docker Compose

```bash
docker compose -f docker/docker-compose.yml up --build -d
```

## Push To Docker Hub

```bash
docker login
docker push <dockerhub-username>/inventra:latest
```
