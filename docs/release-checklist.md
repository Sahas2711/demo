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

## 3. Smoke test

Run these steps on the built image before the release goes live:

1. Load the landing page and log in as an admin.
2. Create one customer and one product.
3. Create an invoice and open its PDF.
4. Log out, then log in as a staff user.
5. Open a page that the staff role may not use and check that access is refused.

## 4. After the release

- Tag the commit and push the tag.
- Watch the backend log for errors for the first ten minutes.
- Check `/actuator/health` on the live service.

## 5. Rollback

If the smoke test fails after deploy:

1. Redeploy the previous image tag.
2. Keep the database as it is. The migrations are additive.
3. Write down the cause in `CHANGELOG.md` under the next version.

## 6. Version and tag

```bash
git tag -a v<version> -m "Inventra <version>"
git push origin2 v<version>
```

Use the same number in `CHANGELOG.md`, `pom.xml` and `package.json`.
