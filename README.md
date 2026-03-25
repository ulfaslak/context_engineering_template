# Context Engineering for Coding Agents

A template for building persistent, structured context around AI coding agents. Designed for Claude Code but the principles apply to any agent-based development workflow.

## The problem

Coding agents are powerful but amnesiac. Each session starts from zero. Without persistent context, agents make inconsistent decisions, contradict previous work, introduce architectural drift, and force you to re-explain the same things every conversation.

**Context engineering** is the practice of building structured, persistent documents that give agents the information they need to make good decisions autonomously — across sessions, across tasks, across subagents working in parallel.

## The DNA metaphor

This template uses a concept called **DNA** — a set of living documents that define what your project *is*. Just as biological DNA encodes the rules that keep an organism coherent as it grows, project DNA encodes the architectural decisions, product definition, and conventions that keep your codebase coherent as agents build it.

The key properties of DNA:

1. **It's the source of truth.** Agents read DNA before writing code. Code conforms to DNA, not the other way around.
2. **It grows with the project.** When implementation introduces new structure, DNA is updated to reflect it — *before* the code that depends on it.
3. **It never drifts.** Every line in DNA reflects current reality or an intentional commitment. Nothing aspirational, nothing stale.
4. **Humans are gatekeepers.** Agents don't unilaterally change guardrails. They propose changes and wait for approval.

## What's in this template

```
├── CLAUDE.md                          # Agent instructions — the "how to work" document
├── AGENTS/
│   ├── DNA/
│   │   ├── PRODUCT.md                 # What you're building and why
│   │   ├── ARCHITECTURE.md            # How the codebase is structured
│   │   ├── TECH_DECISIONS.md            # Technology choices and conventions
│   │   ├── DEVELOPMENT.md             # How to set up, test, and deploy
│   │   ├── DESIGN.md                  # (optional) Visual design system
│   │   └── UI_SPEC.md                 # (optional) Screen-by-screen UI spec
│   ├── DEFERRED.md                    # Known-but-not-now work items
│   ├── HUMAN_TODO.md                  # Tasks requiring human action
│   └── UNTESTED.md                    # Changes needing manual verification
├── .claude/
│   ├── commands/
│   │   ├── cleanse.md                 # DNA health check workflow
│   │   └── ship.md                    # PR + merge workflow
│   ├── hooks/
│   │   └── lint-check.sh             # Example post-edit linting hook
│   └── settings.json                  # Claude Code settings
```

### The layers

**Layer 1 — DNA (what the project is)**
The `AGENTS/DNA/` folder contains the guardrails. These files define your product, architecture, conventions, and development setup. Agents read these before every session. When agents build something new, they update the DNA first, then write the code.

**Layer 2 — Workflow (how agents work)**
`CLAUDE.md` defines the agent's workflow: how to plan, how to implement, how to handle issues, when to ask questions, when to just build. It also describes who you are and how you prefer to collaborate.

**Layer 3 — Operational scaffolding (what not to forget)**
`DEFERRED.md`, `HUMAN_TODO.md`, and `UNTESTED.md` prevent things from falling through cracks. Deferred items have trigger conditions so they mature instead of rot. Untested items ensure visual changes get verified.

**Layer 4 — Commands & hooks (reusable workflows)**
Custom slash commands (`/cleanse`, `/ship`) encode multi-step workflows the agent can execute on demand. Hooks run automatically after certain tool uses (e.g., linting after every edit).

## How to use this template

1. **Copy this folder into your project root** (or use it to start a new project).
2. **Fill in CLAUDE.md** — especially the "About the human" section and any project-specific workflow details.
3. **Fill in the DNA files** — start with PRODUCT.md and TECH_DECISIONS.md, then ARCHITECTURE.md as you write code. Each file has section headings with guidance and examples.
4. **Start working with your agent.** The agent will read the DNA at the start of each session. As you build, the DNA grows with you.
5. **Run `/cleanse` periodically** to check that DNA and code stay in sync.

## The intended workflow

These files are designed around a branch-based development workflow where you and your agent collaborate on features iteratively. A typical cycle looks like this:

```
 1. Discuss        You describe what you want to build. The agent reads the DNA,
                   asks clarifying questions, and writes a plan (Goal / DNA impact
                   / Steps). You approve or refine it.

 2. Implement      The agent creates a feature branch and builds — either directly
                   or by dispatching a subagent in an isolated worktree. DNA is
                   updated before the code that depends on it.

 3. Test           You (or the agent) verify the changes work. This might mean
                   running tests, spinning up a local staging environment, or
                   manually clicking through a UI. Anything the agent can't verify
                   programmatically goes into UNTESTED.md.

 4. Ship           When you're satisfied, run `/ship` — the agent opens a PR (or
                   merges an existing one), and cleans up the
                   branch and worktree. Deferred items and human TODOs are captured
                   along the way.

 5. Cleanse        Periodically, run `/cleanse` to audit DNA against the codebase.
                   This catches drift before it compounds.
```

The commands in `.claude/commands/` are where you encode the specifics of *your* workflow. The template includes `/cleanse` and `/ship` as starting points, but you should customize them and add your own. For example, you might add:

- `/stage` — build and run a local staging environment (Docker, preview deploy, etc.)
- `/reset` — wipe and rebuild your local database
- `/deploy` — push to production after a merge
- `/review` — run a pre-merge checklist (tests, type checks, lint, DNA consistency)

The key idea is that **multi-step workflows that you repeat become slash commands**. This turns tribal knowledge into executable procedures that the agent follows consistently every time.

## Core principles

### DNA before code
Agents update DNA files *before* writing the code that depends on them. This ensures any agent (or human) reading DNA at any point sees the current truth, even mid-implementation.

### Plans are disposable, DNA is durable
Implementation plans live in issues or conversations — they're consumed once and discarded. DNA captures the *outcomes* of those plans: the decisions made, the architecture chosen, the conventions adopted. Plans tell you what to do next; DNA tells you what's true now.

### Deferred is not forgotten
When you skip something, it goes in DEFERRED.md with a **trigger condition** — the specific event or threshold that would make it urgent. Items without triggers rot. Items with triggers mature.

### The cleanse ritual
Periodically run `/cleanse` to check DNA against the implementation. A shallow cleanse skims for obvious drift. A deep cleanse reads every source file. This is how you prevent cancer — small inconsistencies that compound over time into incoherent architecture.

### Teach the agent who you are
The "About the human" section in CLAUDE.md isn't vanity — it's the highest-leverage context you can provide. An agent that knows your expertise level, your blind spots, and your preferences makes dramatically better decisions and explanations.

## Recommended plugins and integrations

### Superpowers (Claude Code plugin)

The [Superpowers plugin](https://github.com/claude-plugins-official/superpowers) adds a structured design-then-plan pipeline that complements the DNA workflow:

1. **Brainstorming** — the agent explores your intent through one-question-at-a-time dialogue, then produces a design spec. User approves before moving on.
2. **Writing plans** — takes the approved spec and produces a step-by-step implementation plan with exact files, code, and test commands. User approves before code is written.
3. **Executing plans** — mechanically follows the plan, task by task.

Each stage has a hard gate requiring your approval. This enforces the "implementation plans" discipline described in CLAUDE.md, but with more structure and automated quality review between stages. Highly recommended for non-trivial features.

### Issue tracker MCP servers

MCP servers let the agent talk to your issue tracker directly — creating issues, updating statuses, linking PRs — without copy-paste. Examples:

**Jira / Atlassian:**
```bash
claude mcp add atlassian-jira \
  -e JIRA_URL=https://your-domain.atlassian.net \
  -e JIRA_USERNAME=your-email@company.com \
  -e JIRA_API_TOKEN=your-api-token \
  -- uvx mcp-atlassian
```

**Linear:**
```bash
claude mcp add linear -- npx -y @anthropic/linear-mcp-server
```

With an MCP server connected, the workflow in CLAUDE.md becomes fully automated: the agent creates the issue in your tracker, moves it through statuses as it works, and links the PR when done.

## Adapting to your project

- **No UI?** Delete DESIGN.md and UI_SPEC.md.
- **No issue tracker?** Simplify the issues section in CLAUDE.md.
- **Different agent?** The DNA concept works with any agent. CLAUDE.md is Claude Code-specific, but the workflow patterns translate.
- **Team project?** The DNA becomes even more valuable — it's shared context that keeps multiple humans and agents aligned.

## Further reading

- [Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) — Anthropic's guide to agent design
