# Development

## Prerequisites

<!-- List what's needed to run the project locally.

Example:
"- Node.js 20+
- pnpm
- Docker (for local Postgres)"
-->

## Local setup

<!-- Step-by-step instructions to get the project running from scratch.

Example:
"1. Install dependencies: `pnpm install`
2. Start Postgres: `docker compose up -d`
3. Copy env: `cp .env.example .env` and fill in your keys
4. Run migrations: `pnpm db:migrate`
5. Seed data: `pnpm db:seed`
6. Start dev server: `pnpm dev`"
-->

## Environment variables

<!-- Document required and optional env vars.

Example:
"Required:
- `DATABASE_URL` — Postgres connection string
- `AUTH_SECRET` — random string, min 32 chars (`openssl rand -hex 32`)

Optional:
- `GOOGLE_CLIENT_ID` / `GOOGLE_CLIENT_SECRET` — for Google OAuth (falls back to email/password if unset)"
-->

## Database

<!-- How to work with the database: migrations, seeding, resetting.

Example:
"Generate a migration after schema changes:
```bash
pnpm db:generate
```

Apply migrations:
```bash
pnpm db:migrate
```

Reset database (wipe and rebuild):
```bash
docker compose down -v && docker compose up -d
pnpm db:migrate
pnpm db:seed
```"
-->

## Testing

<!-- How to run tests. Include both unit and integration if applicable.

Example:
"Unit tests (fast, mocked dependencies):
```bash
pnpm test
```

Integration tests (real database):
```bash
pnpm test:integration
```

Always run both before declaring work done."
-->

## Deployment

<!-- How the project is deployed. Include enough detail for an agent to deploy autonomously
if you want that capability.

Example:
"Deployed via GitHub Actions on push to main. CI builds a Docker image, pushes to
GHCR, then SSHes into the VPS to pull and restart.

Manual deploy:
```bash
ssh deploy@your-server 'cd ~/app && docker compose pull && docker compose up -d'
```"
-->
