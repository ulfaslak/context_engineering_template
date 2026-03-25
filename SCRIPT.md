# Workshop Kickoff Script (30 min)

## Section 1: Recap + evolution (5 min)

### Slide 1 — Title slide
"Context Engineering Workshop" / date / your name + credentials

### Slide 2 — "The two pillars"
Quick visual recap:
- Persistent context: structured documents in your repo that tell agents what the project is
- Implementation plans: agent asks questions, produces a plan, you approve before code is written

### Slide 3 — "Today you build both"
The bridge slide. You watched the webinar — now you're going to do it for real, on your actual codebase. By end of day you'll have a working context setup committed to your repo and the experience of using it to build a feature.

## Section 2: The existing-codebase problem (8 min)

### Slide 4 — "You have code you didn't write"
You have a large Flutter app with 1100+ story points remaining and a Q4 deadline. The original code was started by a consultancy. Now it's yours — and you need to accelerate.

### Slide 5 — "The temptation"
"Just let the agent read the codebase and generate the docs."

Why this is dangerous:
- The agent codifies what *is*, not what *should be*
- Dead code, inconsistent patterns, and questionable consultancy decisions become ground truth
- Every future agent session inherits those flawed assumptions

### Slide 6 — "The right approach"
Human decides, agent assists.

- You read the code *with* the agent's help (it's great at exploring and explaining)
- But *you* decide what the architecture should be going forward
- The DNA documents encode your intent, not a snapshot of legacy code

### Slide 7 — "Where to start"
The starting order:
1. **PRODUCT.md** — You know what you're building. The agent doesn't need code for this.
2. **TECH_DECISIONS.md** — What conventions and tools going forward. What to keep, what to change from the consultancy's work.
3. **ARCHITECTURE.md** — What exists and where things go. Document how TinyController talks to the robots and the backend — the communication stack, the mission system, the map framework. These are the interfaces an agent will guess wrong about.

These don't need to be complete. DNA is a living document — it grows as you build. Anything you can't specify today gets specified when you make that decision, and the agent updates the docs at that point. Start with what you know now.

## Section 3: The template walkthrough (12 min)

### Slide 8 — "The template"
Show the full file tree. Brief orientation — four layers:
- DNA files (what the project is)
- CLAUDE.md (how the agent works)
- Operational scaffolding (what not to forget)
- Commands & hooks (reusable workflows)

### Slide 9 — "DNA files"
Walk through each briefly:
- PRODUCT.md — product vision, features, scope. Written by humans, for agents.
- TECH_DECISIONS.md — flat lookup of technology rulings. The agent checks this before every choice.
- ARCHITECTURE.md — file structure, data models, key patterns. The API contract lives here.
- DEVELOPMENT.md — how to set up, test, deploy. So the agent can run your project without asking.
- DESIGN.md + UI_SPEC.md — optional, for projects with a UI.

### Slide 10 — "CLAUDE.md: teaching the agent how to work"
Two key parts:
- The workflow: read DNA → plan → implement → update DNA
- "About the human": your expertise, your blind spots, how you like to collaborate. This changes how the agent explains things, what it assumes, and when it asks vs. just builds.

### Slide 11 — "Where work comes from"
Three entry points for creating issues:
1. **Direct request** — you tell the agent what to build, it brainstorms and plans with you.
2. **Meeting notes** — you record a meeting, feed the transcript to the agent, it extracts action items and creates Jira tickets. This works especially well when the agent has your project context — it knows what "the API" or "the onboarding flow" means.
3. **Existing tickets** — someone creates a Jira ticket manually. The agent fetches it and starts from there.

All three converge on the same planning pipeline.

### Slide 12 — "The planning pipeline"
Once there's a task — however it originated — the agent follows the same discipline:
1. **Brainstorm** — agent asks questions until it fully understands the intent. Produces a design spec. You approve.
2. **Plan** — agent turns the spec into step-by-step implementation. You approve.
3. **Execute** — agent follows the plan. No improvising.

If the Jira ticket is already detailed enough, the agent can skip straight to planning. If it's vague ("improve onboarding"), it starts with brainstorming.

### Slide 13 — "Your agent talks to Jira"
MCP servers connect the agent to external tools. With Jira connected:
- Extract action items from a meeting transcript → create tickets in Jira
- Fetch a ticket and start brainstorming from it
- Move tickets through statuses as the agent works
- Link PRs when done

One-liner to set up. Same concept works for Confluence, GitHub, Slack, etc.

### Slide 14 — "Operational scaffolding"
The files that prevent things from falling through cracks:
- DEFERRED.md — things you're skipping *on purpose*, with a trigger condition for when they become urgent
- UNTESTED.md — changes that need human eyes
- HUMAN_TODO.md — tasks requiring human action

### Slide 15 — "Commands: encoding your workflow"
Slash commands turn repeatable multi-step workflows into one-word invocations:
- `/cleanse` — audit DNA against the codebase
- `/ship` — merge PR, update issues, clean up

Any workflow you repeat becomes a command. You'll create your own during the workshop.

## Section 4: Today's plan (5 min)

### Slide 16 — "Today's schedule"
- **Morning: Bootstrap DNA for your codebase**
  - Start with PRODUCT.md and TECH_DECISIONS.md — these come from your heads, not the code
  - Then ARCHITECTURE.md — use the agent to explore the existing code, but you decide what to document
  - Goal: a working DNA folder you can commit to your repo today

- **Afternoon: Use the DNA to build something**
  - Pick a small feature or fix from your backlog
  - Run the full workflow: brainstorm → plan → implement → PR
  - Experience the difference context makes

### Slide 17 — "What success looks like"
You leave today with:
- A context setup committed to your repo that every agent session will use from now on
- The experience of going through the full workflow at least once
- Custom slash commands that fit your team's process
