---
description: Pre-deploy checklist. Blocks deployment until all critical checks pass.
---

Run the pre-deploy checklist. For each item, actually verify it — don't just list it.

## Critical (deploy blocked if any fail)
- [ ] All tests passing (`npm test` / `pytest` / relevant test command)
- [ ] No hardcoded secrets, API keys, or dev URLs in production code (grep for them)
- [ ] Environment variables set for production (check .env.example vs. deployment config)
- [ ] Database migrations up to date and applied
- [ ] Authentication flow works end-to-end
- [ ] Payment/Stripe webhooks configured and tested

## Important (deploy with known issues if acknowledged)
- [ ] Error tracking (Sentry or equivalent) connected and sending events
- [ ] Logging configured (structured logs, not print statements)
- [ ] CORS configured correctly for production domain
- [ ] Rate limiting on public API endpoints
- [ ] Health check endpoint responding

## Nice to Have (note but don't block)
- [ ] Uptime monitoring configured (UptimeRobot, Betterstack, etc.)
- [ ] DNS/SSL configured and verified
- [ ] README updated with deployment instructions
- [ ] CHANGELOG updated

For each failed check, explain:
1. What's wrong
2. The risk of deploying without fixing it
3. How long the fix would take
4. Your recommendation: FIX NOW or SHIP WITH KNOWN ISSUE

**Do not say "looks good to deploy" unless every Critical item passes.**
