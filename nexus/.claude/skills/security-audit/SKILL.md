---
name: security-audit
description: "Audits a feature or API route against the Nexus 20-item security checklist. Run this on every new API route and every AI endpoint before marking work complete."
argument-hint: "[path to route or feature]"
user-invocable: true
allowed-tools: Read, Glob, Grep
---

When this skill is invoked:

1. **Read `docs/security-checklist.md`** to load all 20 items.

2. **Read the target file(s)** — API route(s), components, DB migrations.

3. **Check applicable items:**

   **For every API route:**
   - [ ] SEC-01: Auth check before any logic (`auth()` returns userId + orgId, 401 if missing)
   - [ ] SEC-02: All queries filtered by `org_id` (no cross-tenant data exposure)
   - [ ] SEC-03: RBAC enforced at API layer
   - [ ] SEC-09: Input validated with Zod before touching DB
   - [ ] SEC-16: No secrets in source code
   - [ ] SEC-19: Only HTTPS calls to external services
   - [ ] SEC-20: Internal errors not leaked in API responses

   **Additionally for AI endpoints:**
   - [ ] SEC-12: Anthropic API key not in client bundle
   - [ ] SEC-13: Rate limiting implemented (per user + per org)
   - [ ] SEC-14: User input sanitized before prompt inclusion
   - [ ] SEC-15: AI response not executed as code or rendered as raw HTML

   **For DB migrations:**
   - [ ] SEC-05: RLS enabled in same migration that creates the table
   - [ ] SEC-06: RLS policies scope to authenticated org
   - [ ] SEC-07: No direct client-side Supabase queries introduced
   - [ ] SEC-08: Service role key not in any client-side file

   **For auth flows:**
   - [ ] SEC-04: Clerk webhook signature verified

   **For file uploads:**
   - [ ] SEC-10: Type validation, size limits, virus scanning

   **For all code:**
   - [ ] SEC-11: No raw user input in SQL or shell commands
   - [ ] SEC-17: All secrets via environment variables
   - [ ] SEC-18: Different secret values per environment

4. **Output the audit report:**

```
## Security Audit: [Feature/Route Name]

### Verdict: [PASS / FAIL]

### Checked Items
| Item | Status | Notes |
|------|--------|-------|
| SEC-01 | ✅ PASS | auth() on line 3 |
| SEC-09 | ✅ PASS | Zod schema validated on line 12 |
| SEC-13 | ❌ FAIL | No rate limiting on /api/nexus-iq/query |

### Failures (must fix before merge)
- **SEC-13**: Missing rate limiter on /api/nexus-iq/query route.
  Fix: Add Upstash Redis rate limit middleware. See existing pattern in /api/nexus-iq/insights/route.ts.

### Not Applicable
- SEC-04 (webhook signature) — not a webhook endpoint
- SEC-10 (file uploads) — no file handling in this route

### Verdict Rationale
[PASS: All applicable items passed.]
[FAIL: N items require fixes before this can merge.]
```

5. **If PASS:** notify Engineering Lead and QA Lead that the feature is clear.

6. **If FAIL:** list each failure with a specific fix recommendation and a
   reference to an existing correct pattern in the codebase where possible.
   Do NOT issue a PASS with caveats. Either it passes or it fails.
