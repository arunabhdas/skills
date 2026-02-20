---
description: Revenue impact analysis. Evaluates whether a feature is worth building before writing code.
---

I'm about to describe a feature or task. Before I build it, run this analysis:

## 1. Revenue Impact
- Will this directly increase MRR? By how much (estimate)?
- Will this help close a specific deal in the pipeline?
- Will this reduce churn? For how many customers?

## 2. Customer Demand
- How many customers have asked for this? (Check issues, feedback, support tickets if available)
- Is this solving a problem customers have, or a problem I think they have?

## 3. Effort Estimate
- How many hours/days to build an MVP version?
- What's the tech stack involved?
- Any external dependencies or risks?

## 4. ROI Score
Calculate: (Estimated monthly revenue impact × 12) ÷ (Hours to build × $200/hr)
- Score > 5: **BUILD IT** — high ROI, prioritize immediately
- Score 2-5: **CONSIDER IT** — decent ROI, schedule in upcoming sprint
- Score < 2: **DEFER IT** — low ROI, backlog or kill

## 5. Verdict
Give one of:
- **BUILD IT NOW** — revenue-critical, do it this sprint
- **BUILD IT NEXT** — good ROI, schedule for next sprint
- **DEFER IT** — low priority, add to backlog with a trigger condition for when to revisit
- **KILL IT** — not worth building. Be honest about why.

If this is a vanity feature (looks impressive but doesn't generate revenue), say so directly.
If I'm procrastinating on something harder by building something easier, call that out too.
