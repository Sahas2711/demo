# Local Development Notes

Notes for running Inventra on a developer machine.

## Prerequisites

- Java 21 and Maven 3.9
- Node.js 20 or later
- A PostgreSQL database, for example a Neon project

## Environment variables

The backend reads its settings from the process environment. Put your values in
`.env` at the repository root; `spring-dotenv` loads that file on startup.

| Variable | Purpose |
| --- | --- |
| `DB_URL` | JDBC URL of the database |
| `DB_USERNAME` | Database user |
| `DB_PASSWORD` | Database password |
| `JWT_SECRET` | Secret used to sign access tokens |
| `CORS_ALLOWED_ORIGINS` | Origins the browser may call from |

## Backend

```bash
cd backend
mvn spring-boot:run
```

The API starts on `http://localhost:8080/api`. Health is on
`/actuator/health`, and the OpenAPI page is on `/swagger-ui.html`.

Compile without running the tests:

```bash
mvn -DskipTests compile
```

## Frontend

```bash
cd frontend
npm install
npm run dev
```

The dev server runs on `http://localhost:5173` and calls the API through
`VITE_API_BASE_URL`. The default is `/api`, which the dev proxy forwards to the
backend on port 8080.

Type check with `npx tsc -b --noEmit` and build with `npm run build`.

## Common problems

**The backend stops at startup with a database error.** Check `DB_URL`,
`DB_USERNAME` and `DB_PASSWORD`. A Neon URL needs `sslmode=require`.

**The browser blocks a request or the cookies are dropped.** Add the frontend
origin to `CORS_ALLOWED_ORIGINS`. Set `AUTH_COOKIE_SECURE=true` only when the
site is served over HTTPS.

**Port 8080 or 5173 is already in use.** Stop the other process or change
`SERVER_PORT` in `.env`.

## Before you push

1. Run the backend tests: `mvn test`.
2. Run the frontend type check: `npx tsc -b --noEmit`.
3. Read the diff of every file that holds a URL, a key or a password.
4. Confirm that `git status` shows no `.env` file.
