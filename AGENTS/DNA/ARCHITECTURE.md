# Architecture

## File structure

<!-- Describe your project's file organization. You don't need to list every file — focus on
the non-obvious structure that an agent wouldn't guess from the file names alone.

Example:
"The app follows a standard Next.js App Router structure. Key non-obvious files:
- `src/lib/db.ts` — Drizzle ORM client, singleton
- `src/lib/auth.ts` — NextAuth config, session helper
- `src/jobs/` — background job handlers, registered in `src/jobs/register.ts`
- `src/lib/services/` — business logic, one file per domain (tasks, users, notifications)"

Tip: include a command to print the current tree so agents can run it:
-->

To see the current file tree, run:

```bash
tree src -I node_modules --dirsfirst
```

## Data models

<!-- If your project has a database, describe the key non-obvious schema details here.
Don't duplicate what's obvious from the schema code — focus on the things an agent
would get wrong without this context.

Example:
"The source of truth for table schemas is `src/lib/db/schema.ts`. Read it directly
rather than relying on this document.

Key non-obvious details:
- Task `position` is a float for drag-and-drop reordering (allows inserting between
  two items without renumbering)
- `team_members.role` is always 'admin' for now — RBAC is deferred
- Soft delete via `deleted_at` on tasks and teams. Comments are hard-deleted."
-->

## Key patterns

<!-- Document any architectural patterns that aren't standard framework conventions.

Example:
"### Request validation
All API route handlers validate input with Zod schemas before processing. Schemas
live next to the route file (e.g. `src/app/api/tasks/schema.ts`).

### Error handling
Service functions throw typed errors (`NotFoundError`, `ValidationError`). The API
layer catches these and maps to HTTP status codes. Services never return HTTP responses."
-->
