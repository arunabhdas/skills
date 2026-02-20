---
description: Architecture decision framework. Evaluates options and logs decisions in STATUS.md.
---

I'm about to make a technical architecture decision. Walk me through it:

## 1. What Are We Deciding?
State the decision clearly in one sentence.

## 2. Options (Maximum 3)
If there are more than 3 options, we're overthinking it. Collapse similar options.

For each option, evaluate:

| Criteria | Option A | Option B | Option C |
|----------|----------|----------|----------|
| **Time to ship** | X days/weeks | X days/weeks | X days/weeks |
| **Cost** (infra, tools, licenses) | $/mo | $/mo | $/mo |
| **Scalability ceiling** | Handles X users | Handles X users | Handles X users |
| **Reversibility** | Easy/Medium/Hard to change later | ... | ... |
| **Team familiarity** | High/Medium/Low | ... | ... |
| **Vendor lock-in risk** | Low/Medium/High | ... | ... |

## 3. Recommendation
Which option gets us to revenue fastest while keeping the door open for future scale?

Apply these biases:
- Faster to ship > more scalable (we can scale later)
- Managed services > self-hosted (we're a 1-person team)
- Boring technology > exciting technology (proven > trendy)
- Reversible > optimal (if we can change it later, pick the fast one)

## 4. Revisit Trigger
Define when we should reconsider: "Revisit this decision when [specific condition]"
Examples: "...when we hit 1,000 concurrent users", "...when MRR exceeds $50K", "...when this becomes a weekly support ticket"

## 5. Log It
Append the decision to the Architecture Decisions Log in STATUS.md.
