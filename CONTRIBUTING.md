# Contributing to Inventra

Read this file before you open a pull request.

## Branches

Use a short branch name that says what the work does:

- `feature/<name>` for new behaviour
- `fix/<name>` for defects
- `docs/<name>` for documentation only

Branch from `main` and keep `main` deployable.

## Commit messages

- Write the subject in the imperative: "Add invoice filter", not "Added".
- Keep the subject under 72 characters and do not end it with a full stop.
- Use the body to say why the change is needed.
- Make one commit for one change. Do not mix a refactor with a fix.

## Local setup

1. Copy the environment template: `cp .env.example .env`.
2. Fill in your own database values in `.env`. Git ignores this file.
3. Start the backend: `cd backend && mvn spring-boot:run`.
4. Start the frontend: `cd frontend && npm install && npm run dev`.

The backend listens on port 8080 and the frontend on port 5173.

## Checks before a pull request

- `mvn test` in `backend/` must pass.
- `npx tsc -b --noEmit` in `frontend/` must pass.
- `npm run build` in `frontend/` must finish without errors.
- No `.env` file, database password or JWT secret may appear in the diff.
