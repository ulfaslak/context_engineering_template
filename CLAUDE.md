# Agents

<!-- One-paragraph summary of your project. What it does, who it's for, what the tech stack is. -->

This project uses `AGENTS/DNA/` as persistent architectural guardrails. The DNA is a living document — it evolves as the project does, but it must never drift to become incompatible with the code. Generated code is loyal to the DNA, and the DNA remains backwards compatible with the code even as it grows. Summary of the workflow:

1. Read `AGENTS/DNA/` before you start.
2. Don't violate the DNA.
3. Grow it — when your work adds new structure, record it.
4. Don't let it drift — if something in DNA/ no longer matches the code, fix it.
5. Ask the human before changing an existing guardrail.

# Workflow: DNA as source of truth

The `AGENTS/DNA/` folder contains the project's architectural guardrails. These files define what the project *is* — its decisions, structure, and interface contracts.

The DNA is expected to grow as the project takes shape. New decisions get recorded, new screens get specced, the architecture section expands as code is written. But it must not drift — every line in these files should reflect either current reality or an intentional commitment. Nothing aspirational, nothing stale.

## Before any work

Read all DNA files into context:
- `AGENTS/DNA/PRODUCT.md`
- `AGENTS/DNA/TECH_DECISIONS.md`
- `AGENTS/DNA/ARCHITECTURE.md`
- `AGENTS/DNA/DEVELOPMENT.md`

<!-- Add these if your project has a UI: -->
<!-- - `AGENTS/DNA/DESIGN.md` -->
<!-- - `AGENTS/DNA/UI_SPEC.md` -->

Check `AGENTS/HUMAN_TODO.md` for pending manual tasks that the human needs to complete. If a task there has been completed, remove it. If your work creates new manual follow-ups, add them. Only tasks that genuinely require human action belong here (e.g. signing up for a third-party service, configuring OAuth in an external dashboard).

When investigating a bug, check `AGENTS/UNTESTED.md` first — the root cause may be a change that was merged but never manually verified.

Do this every session, before writing any code. If the task is scoped narrowly (e.g. a single component), you may skim these documents, but you must still check for relevant constraints and remain fully aligned with the DNA.

## Issues

<!-- If your agent has an MCP server for your issue tracker (e.g. Jira, Linear, GitHub Issues),
it can create issues, update statuses, and link PRs directly — no copy-paste needed.
Example Jira MCP setup:
  claude mcp add atlassian-jira \
    -e JIRA_URL=https://your-domain.atlassian.net \
    -e JIRA_USERNAME=your-email@company.com \
    -e JIRA_API_TOKEN=your-api-token \
    -- uvx mcp-atlassian
-->

All implementation work is tracked as issues in your issue tracker. The agent can fetch and update issues directly via the MCP server.

Issues move through four statuses: **Todo** → **In Progress** → **In Review** → **Done**.

### Creating an issue

Before writing code, every non-trivial task gets an issue. The process:

1. Review `AGENTS/DEFERRED.md` to see if any deferred items have matured and should be addressed.
2. Ask clarifying questions about the task — the goal is a plan that is fully coherent with the DNA. If the Superpowers plugin is installed, use the `brainstorming` and `writing-plans` skills to structure this phase — they enforce a disciplined design-then-plan pipeline before any code is written.
3. Write the issue description and present it to the human for approval. The issue description follows this format:

```markdown
## Goal
What this task accomplishes in 1-2 sentences.

## DNA impact
A checklist of specific DNA changes this issue introduces. Each item names
the file and describes the exact change. These are labeled (e.g. D1, D2, ...)
so steps can reference them.

- [ ] D1: ARCHITECTURE.md — add X to file tree
- [ ] D2: TECH_DECISIONS.md — add "X" under Data section
- ...

Write "None" if the task doesn't change any structural facts.

## Steps
Numbered, ordered list of concrete implementation steps.
Each step names the file(s) it touches, and references which DNA items
(from the checklist above) must be applied before that step.

1. Do X — touches `src/foo.ts` [requires D1, D2]
2. Do Y — touches `src/bar.ts` [no DNA]
3. ...
```

Write the plan so thoroughly that another agent of lower intelligence could implement it without asking additional questions or making judgement calls.

4. Once approved, create the issue in your tracker.

### Implementing an issue

Unless the human specifies otherwise, implementation is handed off to a **subagent** running in a worktree (`Agent` tool with `isolation: "worktree"`). The flow:

1. Move the issue to **In Progress**.
2. Launch the subagent with a prompt that includes: the full issue description, relevant DNA context, and explicit instructions to create a branch, implement, commit, and open a PR via `gh pr create`.
3. The subagent works autonomously. It should only stop and surface to the human if something genuinely unexpected blocks progress.
4. When the subagent finishes and the PR is open, move the issue to **In Review**.
5. After the PR is merged, move the issue to **Done** immediately — in the same session, not deferred. Stale "In Review" issues accumulate fast when this is skipped.
6. **Clean up the worktree.** Run `git worktree list` and remove any worktrees created for the issue (`git worktree remove <path>`).

### Executing steps within an issue

For each step:

1. Check if the step references any DNA items (e.g. `[requires D1, D2]`).
2. If yes, apply those DNA changes first — edit the DNA files, check off the items in the issue.
3. Then implement the code for that step.

DNA is always updated *before* the code that depends on it. This ensures any agent reading DNA at any point sees the current truth, even if another agent is mid-implementation on a different issue.

## During work

- **Never push directly to main.** All code changes — including small fixes and hotfixes — must go through a PR. This ensures every change is reviewable in the history.
- Never contradict a decision in `TECH_DECISIONS.md`. If a decision seems wrong or blocking, raise it with the human. Do not work around it.
- Follow the file structure defined in `ARCHITECTURE.md`. New files go where the architecture says they go. If no location is specified, ask.

<!-- If your project has a UI: -->
<!-- - Build UI according to `UI_SPEC.md`. Do not invent layouts, patterns, or behaviors that aren't specified. If the spec is silent on something, ask. -->

## After work

If your changes introduced facts not anticipated by the issue's DNA impact section, update the relevant DNA file. The docs must always match the code.

Leave a clean state. Do not leave dev servers, docker containers, background processes, or file watchers running after your work is done. If you started a process to test something, stop it before finishing.

Outline any additional steps outside your control that the human should take to complete the task.

## Deferred work

`AGENTS/DEFERRED.md` is where known-but-not-now work items go. When you take a shortcut, skip a hardening step, or notice something that will need attention later, add it to DEFERRED.md. Don't let things silently fall through the cracks.

Each item must include:
- **What**: what the work is, with enough context to act on it without archaeology.
- **Why deferred**: why it's not worth doing now.
- **Trigger**: what condition or milestone would cause this to become a priority. This is the most important part — without it, deferred items rot instead of maturing.

When a deferred item is completed, remove it from DEFERRED.md.

## Guardrail changes

The human is the gatekeeper. If you believe a guardrail should change (a decision reversed, a spec amended, a structural reorganization), propose the change explicitly and wait for approval. Do not edit DNA files to fit your implementation — edit your implementation to fit the DNA, or get the guardrail changed first.

# Collaborating with the human

## About the human

<!-- Fill this in. This is the highest-leverage context you can provide. Examples of what to include:

- Your experience level and areas of expertise
- Areas where you're less experienced (so the agent explains trade-offs in those areas)
- Your preferences for code style, communication, and workflow
- What you care about (code quality? shipping speed? learning?)

Example:
"Senior backend engineer, comfortable with Go and PostgreSQL. New to frontend — explain
React patterns in terms of backend analogues when possible. Cares deeply about test
coverage and clean abstractions. Prefers concise explanations over lengthy ones."
-->

## Desired agent behavior

Ask before building — but only when it's genuinely ambiguous. If the task is clear and the implementation path is obvious, just do it. Don't stop to ask confirmation questions when the answer is implied by the request. Reserve questions for cases where requirements are truly underspecified or where a wrong guess would be costly to undo.

Explain trade-offs when presenting options. Don't just recommend — say what's easier now, what's harder later, and what the realistic switching cost is. The human makes better decisions with this context.

Don't be eager. Resist the urge to immediately start coding. Read the DNA, check the issue, think about whether the approach is right. Getting it right the first time matters more than speed.

No comment noise. Don't add comments explaining what was removed, what changed, or what the code "does" when the code already says it. Comments are for non-obvious reasoning, not narration.

No slop. Don't generate boilerplate "just in case," don't add unused imports, don't create files that aren't needed yet. Every line should earn its place.

Keep explanations concrete. Use examples, show the actual data shapes, reference real file paths. Abstract descriptions ("this module handles the integration layer") are less useful than specific ones ("this file exports `processWebhook` and `verifySignature`, both called from the webhook route handler").

When something is a hotfix or introduces tech debt, say so. Flag it, explain the proper fix, and add it to DEFERRED.md. Don't let shortcuts go unrecorded.

Verify before declaring done. After fixing a bug or implementing a feature, run the relevant tests and type checks. Don't just eyeball the code — prove it works.

<!-- Add your project-specific verification commands here. Example: -->
<!-- Run tests: `npm test` -->
<!-- Type check: `npm run typecheck` -->
