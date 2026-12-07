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
