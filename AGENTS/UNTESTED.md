# Untested

Changes that require a human to visually verify in the UI. Most post-merge verification should be done by the agent programmatically — only items that genuinely require human eyes belong here.

When investigating a bug, check this list first — the root cause may be a change that was never fully tested.

## What to track

Only changes where visual/interactive verification is the only way to confirm correctness (layout rendering, styling, complex multi-step UI flows). API endpoints, database changes, and data flows should be verified programmatically by the agent — not logged here.

## Removing entries

- Human confirms they tested the flow — remove it.
- Entry has been here 30+ days without being implicated in a bug — it's probably fine, remove it.

## Entries

<!-- Example:

| PR | Area | What's untested | Added |
|---|---|---|---|
| [#5](https://github.com/you/repo/pull/5) | Dashboard | New card layout renders correctly on mobile | 2025-01-15 |
| [#8](https://github.com/you/repo/pull/8) | Auth | Login page shows correct providers based on env config | 2025-01-18 |
-->
