---
description: Devil's advocate review before deploying. Think like a hacker and a pessimist.
---

Play devil's advocate on what I'm about to deploy. Think like a hacker, a hostile user, a sleep-deprived ops engineer at 3am, and Murphy's Law personified.

## Attack Vectors
- **Edge cases**: What inputs did I not think about? Empty strings, null values, extremely long inputs, unicode, SQL injection, XSS?
- **Authentication**: Can someone access this without being logged in? Can User A see User B's data? Are admin endpoints protected?
- **Authorization**: Can a free-tier user access paid features? Can a non-admin perform admin actions?
- **Rate limiting**: Can someone hammer this endpoint? What happens if they do?
- **Data integrity**: Can this create orphaned records? Race conditions? Duplicate entries?

## Failure Scenarios
- **What if Stripe goes down?** Do we handle payment failures gracefully?
- **What if the database is slow?** Are there N+1 queries? Missing indexes?
- **What if the AI API returns garbage?** Do we validate LLM output before showing it to users?
- **What if traffic 10x spikes?** Any single points of failure?
- **What if a user has bad/no internet?** Does the frontend handle network errors?

## Assumptions Check
- What am I assuming about user behavior that might be wrong?
- What am I assuming about data format or quality?
- What am I assuming about third-party service reliability?

## Blast Radius
- If this breaks, who is affected? All users? One customer? Just new signups?
- Can we roll back quickly? Or is this a one-way deployment (DB migration)?
- Do we have a monitoring alert that would catch this failure?

Be pessimistic. Be thorough. Better to catch it now than at 3am on a Sunday.
