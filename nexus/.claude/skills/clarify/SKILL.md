---
name: clarify
description: "The self-answer check. Run this before starting any non-trivial task to surface only genuine blockers, not questions already answered in CLAUDE.md or existing docs. Every agent runs this skill first."
argument-hint: "[task description or feature name]"
user-invocable: true
allowed-tools: Read, Glob, Grep
---

When this skill is invoked:

1. **Read CLAUDE.md completely.**

2. **Read the relevant module spec** (in `design/specs/[module]/`) if it exists.

3. **Read `docs/technical-preferences.md`.**

4. **For each piece of information needed to complete the task, classify it:**

   **Already decided — use it, do not ask:**
   - [ ] Database → Supabase (PostgreSQL)
   - [ ] Auth → Clerk with Google/Microsoft OAuth
   - [ ] Frontend → React, Tailwind CSS, shadcn/ui
   - [ ] Language → TypeScript strict mode
   - [ ] AI layer → Anthropic API, server-side only
   - [ ] State → React Query (server), Zustand (client)
   - [ ] Rate limiting → Required on every AI endpoint
   - [ ] Pagination → Default 50, max 200 on all list endpoints
   - [ ] Design system → Dark industrial, tokens in `docs/design-system.md`
   - [ ] Testing → Vitest (unit), Playwright (E2E)
   - [ ] Deployment → Vercel + Supabase
   - [ ] Error tracking → Sentry
   - [ ] Analytics → PostHog
   - [ ] Security → All 20 items in `docs/security-checklist.md`

5. **Build the questions list** — only include items that are:
   - NOT answered by CLAUDE.md
   - NOT answered by the feature board or existing spec
   - NOT derivable from the tech stack docs
   - Genuinely ambiguous product or architectural decisions

6. **Classify remaining questions by urgency:**
   - **P0**: Cannot proceed without answer. Blocks implementation.
   - **P1**: Important but can make a reasonable assumption and flag it.

7. **Output the result:**

```
## Clarify Result

### Assumptions (from existing docs — no answer needed)
- [List everything self-answered and which doc it came from]

### P0 Questions (blocking)
- [List only if truly blocking — aim for zero]

### P1 Questions (can assume, flagging)
- Q: [question]
  Assumption: [what you'll assume if not answered]

### Proceeding with
- [Summarize what you're about to do, given the above]
```

8. **If P0 questions list is empty:** proceed with the task immediately.
   State your P1 assumptions at the top of your output.

9. **If P0 questions exist:** present ONLY those to the user before continuing.
   Do not ask P1 questions alongside P0s — they are distracting.

**The goal is zero questions.** A well-documented project should allow agents
to self-answer everything and proceed. If you're asking more than 1-2 questions,
you probably haven't read CLAUDE.md thoroughly enough.
