# 🚀 Inventra Deployment Guide

This document explains how to deploy the **Inventra** project using:

* **Frontend** → Vercel
* **Backend** → Render
* **Database** → Neon (PostgreSQL)
* **Docker** → Optional containerized deployment for backend & frontend

---

# 📦 Project Structure

```
inventra/
│── frontend/        # React app
│── backend/         # Spring Boot app
│── docker/
│   ├── frontend.Dockerfile
│   ├── backend.Dockerfile
│── DEPLOYMENT.md
```

---

# 🌐 1. Database Setup (Neon)

### Steps:

1. Go to Neon Console
2. Create a new project
3. Copy connection string

### Example:

```
postgresql://user:password@host/dbname?sslmode=require
```

### Backend Config (`application.properties`)

```
spring.datasource.url=jdbc:postgresql://<host>/<dbname>
spring.datasource.username=<user>
spring.datasource.password=<password>

spring.jpa.hibernate.ddl-auto=update
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect
```

---

# ⚙️ 2. Backend Deployment (Render)

## Option A — Direct Deployment (Recommended)

### Steps:

1. Push backend code to GitHub
2. Go to Render → New Web Service
3. Connect repo
4. Configure:

* **Runtime:** Docker OR Java
* **Build Command:**

  ```
  ./mvnw clean package -DskipTests
  ```
* **Start Command:**

  ```
  java -jar target/backend.jar
  ```

### Environment Variables:

```
SPRING_DATASOURCE_URL=
SPRING_DATASOURCE_USERNAME=
SPRING_DATASOURCE_PASSWORD=
```

---

## Option B — Docker Deployment

### `backend.Dockerfile`

```dockerfile
FROM openjdk:17-jdk-slim

WORKDIR /app
COPY target/backend.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
```

### Deploy on Render:

* Select **Docker**
* Provide repo with Dockerfile

---

# 🎨 3. Frontend Deployment (Vercel)

### Steps:

1. Push frontend to GitHub
2. Go to Vercel → Import Project
3. Select repo

### Build Settings:

```
Framework: React / Vite / CRA
Build Command: npm run build
Output Directory: dist OR build
```

### Environment Variables:

```
VITE_API_BASE_URL=https://your-backend-url.onrender.com
```

---

# 🐳 4. Frontend Docker (Optional)

### `frontend.Dockerfile`

```dockerfile
FROM node:18-alpine

WORKDIR /app
COPY . .

RUN npm install
RUN npm run build

RUN npm install -g serve

EXPOSE 3000

CMD ["serve", "-s", "dist"]
```

---

# 🔗 5. Connecting Frontend ↔ Backend

### In frontend:

```js
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL;
```

### Make sure:

* Backend URL is public (Render)
* CORS is enabled in Spring Boot

### Example CORS Config:

```java
@Configuration
public class CorsConfig {
    @Bean
    public WebMvcConfigurer corsConfigurer() {
        return new WebMvcConfigurer() {
            public void addCorsMappings(CorsRegistry registry) {
                registry.addMapping("/**")
                        .allowedOrigins("*")
                        .allowedMethods("*");
            }
        };
    }
}
```

---

# 🔐 6. Environment Variables Summary

| Service  | Variables              |
| -------- | ---------------------- |
| Backend  | DB URL, USER, PASSWORD |
| Frontend | API BASE URL           |
| Neon     | Connection string      |

---

# ⚡ 7. CI/CD (Optional but Recommended)

### Flow:

1. Push to GitHub
2. Vercel auto-deploys frontend
3. Render auto-deploys backend

---

# 🧠 8. Production Notes (Important)

* Use **PostgreSQL (Neon)** instead of MySQL
* Enable **HTTPS (default in Vercel + Render)**
* Do NOT hardcode secrets
* Use `.env` files locally
* Use **Docker only if needed**, not mandatory

---

# 🧪 9. Local Testing

### Run backend:

```
mvn spring-boot:run
```

### Run frontend:

```
npm run dev
```

---

# ✅ 10. Final Checklist

* [ ] Neon DB connected
* [ ] Backend deployed on Render
* [ ] Frontend deployed on Vercel
* [ ] API URL configured
* [ ] CORS enabled
* [ ] Environment variables set

---

# 🎯 TL;DR

* **Frontend → Vercel (fast + free)**
* **Backend → Render (simple Spring Boot hosting)**
* **DB → Neon (free PostgreSQL)**
* **Docker → optional, not required**
