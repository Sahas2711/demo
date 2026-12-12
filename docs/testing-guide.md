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

## Manual cases for authentication

| Case | Steps | Expected result |
| --- | --- | --- |
| Valid login | Use a known admin account | Tokens are set and the dashboard opens |
| Wrong password | Use a wrong password five times | The account is locked for the set time |
| Expired access token | Wait for the access token to expire | The client refreshes it without a new login |
| Forgot password | Submit a known e-mail | The API answers `email_sent_successfully` |
| Unknown e-mail | Submit an unknown e-mail | The API answers `user_does_not_exist` |

## When a check fails

Fix the cause. Do not delete a test, loosen an assertion or hide an error to
make a check pass. Run only the failed check again after the fix, then run the
full set once before you push.
