## ✅ `INVENTRA_DOCKER.md` 

# 📦 Inventra Deployment Guide

## 🚀 Project Overview
**Inventra** is a full-stack inventory management system built using:
- **Frontend**: React
- **Backend**: Spring Boot
- **Database**: MySQL / PostgreSQL
- **Containerization**: Docker

This document outlines how to deploy the Inventra application using Docker images hosted on DockerHub.

---

## 🐳 Docker Images

The application consists of two main services:

### 1. Backend Service (Spring Boot)
Docker Image:
```

[https://hub.docker.com/r/inventra/backend-service](https://hub.docker.com/r/inventra/backend-service)

```


---

### 2. Frontend Service (React App)
Docker Image:
```

[https://hub.docker.com/r/inventra/frontend-app](https://hub.docker.com/r/inventra/frontend-app)

```

> ⚠️ N.

---

## 📂 Project Structure

```

inventra/
│── backend/
│── frontend/
│── docker-compose.yml
│── INVENTRA_DEPLOYMENT.md

````

---

## ⚙️ Prerequisites

Ensure the following are installed:
- Docker
- Docker Compose
- Git

---

## 🔧 Deployment Steps

### Step 1: Clone the Repository
```bash
git clone https://github.com/vaibhav-kawa/inventra.git
cd inventra
````

---

### Step 2: Create Docker Compose File

```yaml
version: '3.8'

services:
  backend:
    image: inventra/backend-service:latest
    ports:
      - "8080:8080"
    environment:
      - SPRING_DATASOURCE_URL=jdbc:mysql://db:3306/inventra
      - SPRING_DATASOURCE_USERNAME=root
      - SPRING_DATASOURCE_PASSWORD=root

  frontend:
    image: inventra/frontend-app:latest
    ports:
      - "3000:80"

  db:
    image: mysql:8
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: inventra
    ports:
      - "3306:3306"
```

---

### Step 3: Run the Application

```bash
docker-compose up -d
```

---

## 🌐 Access the Application

* Frontend: [http://localhost:3000](http://localhost:3000)
* Backend API: [http://localhost:8080](http://localhost:8080)


## 🛠️ Troubleshooting``

**Fix:**

* Verify DockerHub repository exists
* Check image name and tag
* Ensure images are public or you are logged in

---

## 📌 Future Improvements

* Add CI/CD pipeline using AWS CodePipeline
* Integrate AWS ECS for container orchestration
* Replace local DB with AWS RDS
* Use AWS Amplify for frontend hosting

---

## 👨‍💻 Authors
* Team Inventra

---

## 📄 License

This project is for academic and learning purposes.

```