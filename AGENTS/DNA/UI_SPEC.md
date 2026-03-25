# UI Spec

<!-- OPTIONAL: Include this file if your project has a user interface.
Delete it if your project is a CLI tool, library, API, or anything without a visual UI. -->

Describes screens structurally — not pixels, but enough to build consistent UI without improvising.

For each screen, specify:
- **Layout**: what's on screen and where
- **Components**: interactive elements, states (default, hover, active, disabled, loading, empty)
- **Responsive behavior**: what changes at mobile breakpoint
- **Keyboard shortcuts**: if any

<!-- Add one section per screen/page. Example:

## Dashboard (/)

**Layout**: Sidebar + main content area. Three summary cards at top, activity feed below.

**Cards**:
- Active tasks: count of tasks in "In Progress" status. Links to /tasks?status=in_progress.
- Completed today: count of tasks moved to "Done" today. Links to /tasks?status=done.
- Overdue: count of tasks past due date. Red text when > 0. Links to /tasks?overdue=true.

**Activity feed**: last 20 status changes across all tasks. Each row: task title (linked),
old status → new status, actor name, relative timestamp.

**Empty state**: "No activity yet. Create your first task to get started." with a
"New task" button.

---

## Task list (/tasks)

**Layout**: Filter bar + table.

**Filters**: Status dropdown (All, Todo, In Progress, Done), assignee dropdown, search input.

**Table columns**: Title (linked), Assignee, Status (badge), Due date, Created.

**Pagination**: 25 per page, Previous/Next buttons.

-->
