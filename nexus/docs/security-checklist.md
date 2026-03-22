# Nexus Security Checklist

All 20 items are requirements. No feature is complete until it passes all applicable items.

## Authentication & Authorization

- [ ] **SEC-01** All API routes verify Clerk auth before any logic (`auth()` returns `userId` and `orgId`)
- [ ] **SEC-02** Multi-tenant isolation: every query filters by `org_id` — never return data across orgs
- [ ] **SEC-03** Role-based access enforced at API layer AND database RLS (defense in depth)
- [ ] **SEC-04** Clerk webhook signature verified on all webhook endpoints

## Database

- [ ] **SEC-05** RLS enabled on all Supabase tables — no exceptions
- [ ] **SEC-06** RLS policies scope reads and writes to the authenticated org
- [ ] **SEC-07** No direct client-side Supabase queries — all data goes through API routes
- [ ] **SEC-08** Supabase service role key never exposed to client bundles

## Input Validation

- [ ] **SEC-09** All API inputs validated with Zod before touching the database
- [ ] **SEC-10** File uploads: type validation, size limits, and virus scanning before processing
- [ ] **SEC-11** No raw user input concatenated into SQL or shell commands

## AI / Anthropic

- [ ] **SEC-12** Anthropic API key never sent to client — all AI calls are server-side
- [ ] **SEC-13** Rate limiting on all AI endpoints (per user + per org)
- [ ] **SEC-14** User-provided prompt content sanitized — prevent prompt injection
- [ ] **SEC-15** AI responses never executed as code or rendered as raw HTML

## Secrets & Environment

- [ ] **SEC-16** No secrets in source code, git history, or client bundles
- [ ] **SEC-17** All secrets in environment variables with documented names in `.env.example`
- [ ] **SEC-18** Different secret values per environment (dev/staging/prod)

## Transport & Output

- [ ] **SEC-19** All external calls use HTTPS — no HTTP allowed
- [ ] **SEC-20** API responses do not leak internal error messages, stack traces, or DB schemas to clients

## Running the Checklist

Use the `/security-audit` skill to automatically verify applicable items for any new
feature or changed API route before marking the work complete.
