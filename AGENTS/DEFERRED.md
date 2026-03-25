# Deferred

Known-but-not-now work items. When you take a shortcut, skip a hardening step, or notice something that will need attention later, add it here. Don't let things silently fall through the cracks.

Each item must include:
- **What**: what the work is, with enough context to act on it without archaeology.
- **Why deferred**: why it's not worth doing now.
- **Trigger**: what condition or milestone would cause this to become a priority.

When a deferred item is completed, remove it from this file.

<!-- Example:

### Add rate limiting to public API
**What**: The `/api/v1/` endpoints have no rate limiting. A misbehaving client could overload the server.
**Why deferred**: Traffic is negligible — only internal use so far. Adding rate limiting now means choosing and configuring a library for a problem that doesn't exist yet.
**Trigger**: When the API is exposed to external users, or when traffic exceeds 100 req/min.

### Migrate from SQLite to Postgres
**What**: The app uses SQLite for simplicity. This limits concurrent writes and makes some queries awkward (no JSONB, limited ALTER TABLE).
**Why deferred**: SQLite is fine for single-user local development and early testing. Postgres adds Docker dependency and deployment complexity.
**Trigger**: When deploying to production, or when concurrent write conflicts become an issue.
-->
