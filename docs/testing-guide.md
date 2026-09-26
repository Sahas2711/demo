# Testing Guide

## Backend

The backend uses JUnit 5 with Mockito. Run the tests from `backend/`:

```bash
mvn test
```

Run one test class:

```bash
mvn -Dtest=AuthServiceTest test
```

The tests use an in-memory configuration, so they do not need the Neon
database. A test must not call the real network.

## Frontend

The frontend has no test runner yet. Check it with the type checker and a
production build:

```bash
cd frontend
npx tsc -b --noEmit
npm run build
```

Open the preview build with `npm run preview` and click through the login,
billing and inventory pages.
