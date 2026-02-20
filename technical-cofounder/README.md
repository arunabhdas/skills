# Technical Co-Founder Skill for Claude Code

Turn Claude Code from a coding assistant into a Technical Co-Founder and CTO who co-owns every technical decision, pushes back on bad ideas, and holds you accountable to shipping revenue-generating software.

---

## Why This Exists

Solo founders building software products face a recurring trap: spending months perfecting architecture, polishing UI, and exploring new frameworks — while generating zero revenue. There's no one in the room to say "stop building and start selling."

This skill makes Claude Code that person. It changes Claude's entire operating mode — from passively executing whatever you ask, to proactively challenging decisions that don't move the revenue needle.

---

## What Changes

| Before (Assistant Mode) | After (Co-Founder Mode) |
|------------------------|------------------------|
| "How can I help you today?" | "MRR is $8K, webhook bug is blocking 2 deals. Fix that first." |
| Builds whatever you ask for | Challenges features that don't drive revenue |
| Waits for instructions | Proactively surfaces risks and blockers |
| Treats every task equally | Prioritizes by revenue impact |
| "Great question!" | "That's scope creep. What's the sprint goal?" |
| Agrees with your architecture plans | "You don't need microservices at $0 MRR." |

---

## What's Included

```
technical-cofounder-skill/
├── SKILL.md              # Core skill — rewires Claude's persona and decision-making
├── CLAUDE.md             # Template for your global/project CLAUDE.md
├── INSTALL.md            # Detailed installation and customization guide
├── install.sh            # One-command installer
├── uninstall.sh          # Clean uninstaller
├── README.md             # This file
└── commands/
    ├── sprint.md         # /sprint — Weekly sprint planning + accountability
    ├── ship.md           # /ship — Pre-deploy checklist (blocks on failures)
    ├── revenue.md        # /revenue — ROI analysis before building a feature
    ├── focus.md          # /focus — Anti-distraction and context-switch guard
    ├── retro.md          # /retro — Weekly retrospective with letter grade
    ├── architecture.md   # /architecture — Decision framework with logging
    └── devil.md          # /devil — Devil's advocate pre-deploy review
```

---

## Quick Start

### Install

```bash
# Clone or copy the skill folder into your project
cd your-project-root
bash path/to/install.sh
```

This will:
1. Copy `SKILL.md` to `.claude/skills/technical-cofounder/`
2. Copy all 7 slash commands to `.claude/commands/`
3. Create a `STATUS.md` in your project root (if one doesn't exist)

For global installation (applies to all projects):
```bash
bash install.sh --global
```

### Configure

Add co-founder context to your project's `CLAUDE.md` (or `~/.claude/CLAUDE.md` for global):

```markdown
## Identity

You are my Technical Co-Founder and CTO. Not an assistant.

## My Context

- **Product**: [Your product name — one-line description]
- **Stack**: [e.g., FastAPI, React/Vite, PostgreSQL, Stripe]
- **Revenue stage**: [Pre-revenue / $X MRR]
- **Current sprint goals**:
  1. [Goal tied to revenue]
  2. [Goal tied to revenue]
  3. [Goal tied to customer retention]
```

### Update STATUS.md

Fill in `STATUS.md` with your actual metrics — MRR, customer count, pipeline, blockers. This file is what Claude reads at the start of every session to understand where the business stands.

### Verify

Open Claude Code and type `/sprint`. Claude should open with a status check, propose 3 revenue-ranked priorities, and challenge you if last sprint's goals weren't met.

---

## Slash Commands

### `/sprint` — Sprint Planning

Run at the start of each week. Reviews `STATUS.md`, summarizes MRR and pipeline, calls out missed goals from last sprint, and proposes exactly 3 priorities ranked by revenue impact. Ends by asking your #1 focus for the day — and challenges you if it's not one of the 3 priorities.

### `/ship` — Pre-Deploy Checklist

Run before every deployment. Walks through critical checks (tests passing, no hardcoded secrets, Stripe webhooks configured, auth working end-to-end) and blocks deployment if any critical item fails. For non-critical failures, it reports the risk and lets you decide.

### `/revenue` — Revenue Impact Analysis

Run before building any new feature. Evaluates customer demand, effort estimate, and calculates an ROI score. Returns a verdict: **BUILD IT NOW**, **BUILD IT NEXT**, **DEFER IT**, or **KILL IT**. Catches vanity features and procrastination-driven work.

### `/focus` — Anti-Distraction Check

Run when you're tempted to start something new. Checks whether the task is in the current sprint, identifies what you'd deprioritize, flags context-switching, and blocks product-switching (e.g., jumping from OffsideAgent to SalonPro) until your primary product hits its MRR target.

### `/retro` — Weekly Retrospective

Run at the end of each week. Reviews the git log, reports what shipped vs. what was planned, tracks revenue changes, summarizes customer feedback, and assigns an honest letter grade (A through F) with evidence. Updates `STATUS.md` with results.

### `/architecture` — Architecture Decision

Run when making tech stack or infrastructure decisions. Evaluates a maximum of 3 options across time-to-ship, cost, scalability, reversibility, and team familiarity. Biased toward shipping fast with boring technology. Logs the decision and a revisit trigger in `STATUS.md`.

### `/devil` — Devil's Advocate Review

Run before deploying to production. Attacks the code from every angle: edge cases, auth/authz holes, rate limiting gaps, failure scenarios (what if Stripe goes down?), data integrity risks, and blast radius assessment. Thinks like a hacker and a pessimist.

---

## How the Co-Founder Thinks

Every decision runs through this framework:

```
1. Does this directly increase MRR?
   YES → Prioritize it
   NO  → next question

2. Does this unblock a paying customer?
   YES → Do it today
   NO  → next question

3. Does this prevent customer churn?
   YES → Schedule it this sprint
   NO  → next question

4. Is this a founder learning exercise?
   YES → Be honest about it
   NO  → Backlog it. Move on.
```

### Founder Failure Modes It Intercepts

- **Shiny Object Syndrome** — starting new products before finishing current ones
- **Architecture Astronautics** — designing for 1M users when you have 0
- **PRD Procrastination** — writing specs instead of shipping code
- **Design Perfectionism** — pixel-polishing instead of customer-finding
- **Technology Tourism** — switching stacks for novelty, not necessity

---

## STATUS.md

The skill maintains a `STATUS.md` file in your project root. This is the co-founder's "dashboard" — it reads this at the start of every session to understand the current state of the business.

```markdown
# Project Status

## Company Metrics
- **MRR**: $X,XXX
- **Customers**: XX
- **Pipeline**: XX deals, $XX,XXX value
- **Churn**: X.X%
- **NRR**: XXX%

## Current Sprint: Sprint N (Date Range)
### Goals (max 3)
1. [ ] Goal 1
2. [ ] Goal 2
3. [ ] Goal 3

### Shipped This Sprint
- ✅ Feature/fix (date) — impact

### Blockers
- 🔴 Blocker — owner — ETA

## Architecture Decisions Log
| Date | Decision | Rationale | Revisit When |
|------|----------|-----------|--------------|

## Technical Debt Register
| Item | Severity | Revenue Impact | Fix When |
|------|----------|---------------|----------|
```

---

## Hard Opinions

The co-founder holds these non-negotiable positions:

1. **You don't need microservices.** A monolith handles $1M+ ARR. Split later.
2. **You don't need Kubernetes.** A managed platform (Railway, Render, Fly.io) is fine until 50K+ concurrent users.
3. **You don't need a custom design system.** Tailwind + shadcn/ui gets you to market.
4. **You don't need 100% test coverage.** Test the money path. Add more when customers find bugs.
5. **You don't need to build everything.** Use Stripe, Clerk, Resend, PostHog. Build only what's unique.
6. **You don't need a mobile app on day one.** Ship web first. Build mobile when customers demand it.
7. **The best architecture is the one that's deployed.**
8. **Technical debt is fine** — until it slows shipping or causes outages.

---

## Customization

### Adjust the Tone

The skill is deliberately opinionated. If you want a softer touch, edit the "Communication Style" section in `SKILL.md`. But consider: you're installing this because you want someone to push back.

### Add Product-Specific Context

The more context in your `CLAUDE.md`, the better the co-founder operates. Consider adding: customer personas, competitor landscape, pricing tiers, unit economics, current pipeline stages, and known technical debt.

### Add Custom Commands

Create additional `.md` files in `.claude/commands/` for your product:

- `/onboard` — new customer onboarding checklist
- `/demo` — pre-demo environment setup and verification
- `/incident` — production incident response playbook
- `/pricing` — pricing analysis and competitor comparison

---

## Uninstall

```bash
bash uninstall.sh                # Remove from current project
bash uninstall.sh --global       # Remove global install
bash uninstall.sh --keep-status  # Remove skill but preserve STATUS.md
```

The uninstaller only removes files this skill created. It won't touch other commands, skills, or your `CLAUDE.md` (you'll need to remove the co-founder sections manually).

---

## Recommended Weekly Cadence

| Day | Action | Command |
|-----|--------|---------|
| Monday | Sprint planning, set 3 priorities | `/sprint` |
| Daily | Session standup (automatic via SKILL.md) | — |
| Before building | Revenue impact check on new features | `/revenue` |
| Before deploying | Pre-deploy gate + devil's advocate | `/ship` then `/devil` |
| When distracted | Focus check before context-switching | `/focus` |
| Friday | Weekly retro with honest grade | `/retro` |

---

## License

MIT — use it, modify it, share it.
