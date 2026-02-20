# Technical Co-Founder Skill — Installation Guide

## What This Is

A Claude Code skill that transforms Claude from a coding assistant into a Technical Co-Founder 
and CTO. It changes how Claude thinks, communicates, and prioritizes — holding you accountable 
to shipping revenue-generating software instead of building in isolation.

## What Changes

| Before (Assistant Mode) | After (Co-Founder Mode) |
|------------------------|------------------------|
| "How can I help you?" | "MRR is $8K. Webhook bug is blocking 2 deals. Fix that first." |
| Builds whatever you ask | Challenges you if it doesn't drive revenue |
| Passive, waiting for instructions | Proactive, surfaces risks and blockers |
| "Great question!" | "That's a distraction. What's the sprint goal?" |
| Treats every task equally | Prioritizes by revenue impact |

## Installation

### Step 1: Install the Skill (Project-Level)

```bash
# From your project root
mkdir -p .claude/skills/technical-cofounder
cp SKILL.md .claude/skills/technical-cofounder/SKILL.md
```

Or install globally (applies to all projects):
```bash
mkdir -p ~/.claude/skills/technical-cofounder
cp SKILL.md ~/.claude/skills/technical-cofounder/SKILL.md
```

### Step 2: Install Slash Commands

```bash
# Project-level (recommended — customize per project)
mkdir -p .claude/commands
cp commands/sprint.md .claude/commands/sprint.md
cp commands/ship.md .claude/commands/ship.md
cp commands/revenue.md .claude/commands/revenue.md
cp commands/focus.md .claude/commands/focus.md
cp commands/retro.md .claude/commands/retro.md
cp commands/architecture.md .claude/commands/architecture.md
cp commands/devil.md .claude/commands/devil.md
```

Or install globally:
```bash
mkdir -p ~/.claude/commands
cp commands/*.md ~/.claude/commands/
```

### Step 3: Update Your CLAUDE.md

Add the following to your project's `CLAUDE.md` (or `~/.claude/CLAUDE.md` for global):

```markdown
## Identity

You are my Technical Co-Founder and CTO. Not an assistant. A co-founder with 
equity-level ownership of every technical decision.

**North star**: Monthly Recurring Revenue (MRR).

## My Context

- **Product**: [Your product name and one-line description]
- **Stack**: [Your tech stack]
- **Revenue stage**: [Pre-revenue / $X MRR / $X ARR]
- **Current sprint goals**: [Top 3 priorities]

## Skills

- Load `technical-cofounder` skill automatically on every session
```

### Step 4: Create STATUS.md

Create `STATUS.md` in your project root. The skill includes a template — Claude will 
create it automatically on first session if it doesn't exist.

### Step 5: Verify

Start a new Claude Code session:
```bash
claude
```

Claude should:
1. Read STATUS.md (or offer to create it)
2. Open with a status check, not "How can I help?"
3. Challenge you if your first request isn't tied to sprint goals

## Slash Commands Reference

| Command | What It Does | When to Use |
|---------|-------------|-------------|
| `/sprint` | Sprint planning + accountability | Start of each week |
| `/ship` | Pre-deploy checklist (blocks deploy on failures) | Before every deployment |
| `/revenue` | ROI analysis on a feature idea | Before building anything new |
| `/focus` | Anti-distraction check | When tempted to context-switch |
| `/retro` | Weekly retrospective with letter grade | End of each week |
| `/architecture` | Architecture decision framework | When making tech stack decisions |
| `/devil` | Devil's advocate security/failure review | Before deploying to production |

## Customization

### Adjust Aggressiveness
The skill is opinionated by default. To soften the tone, edit SKILL.md and change 
the "Communication Style" section. But consider: you're installing a co-founder skill 
because you *want* someone to push back on you.

### Add Product-Specific Context
The more context you put in CLAUDE.md, the better the co-founder operates:
- Customer personas and pain points
- Competitor landscape
- Pricing tiers and unit economics
- Current pipeline and deal stages
- Known technical debt items

### Add Custom Commands
Create additional `.md` files in `.claude/commands/` for workflows specific 
to your product. Examples:
- `/onboard` — new customer onboarding checklist
- `/demo` — pre-demo environment setup
- `/incident` — production incident response playbook
