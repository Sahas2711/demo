# Release Checklist

Work through this list before you tag a release.

## 1. Code state

- `main` is green and no pull request is open for the release.
- The version in `backend/pom.xml` and `frontend/package.json` is the same.
- `CHANGELOG.md` has an entry for the new version.

## 2. Environment

- `DB_URL`, `DB_USERNAME` and `DB_PASSWORD` point at the target database.
- `JWT_SECRET` is a long random value and is not the example value.
- `AUTH_COOKIE_SECURE=true` when the site is served over HTTPS.
- `CORS_ALLOWED_ORIGINS` lists only the real frontend origins.
