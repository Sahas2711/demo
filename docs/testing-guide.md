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
