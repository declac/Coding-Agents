# Agent Coordination Rules

## Hierarchy

```
Founder (you)
    └── CTO
            ├── PM Lead
            │     ├── pm-shop-floor
            │     ├── pm-orders
            │     ├── pm-scheduling
            │     ├── pm-machines
            │     ├── pm-inventory
            │     ├── pm-quality
            │     ├── pm-workforce
            │     ├── pm-finance
            │     ├── pm-platform
            │     └── pm-nexus-iq
            ├── Engineering Lead
            │     ├── eng-backend
            │     ├── eng-frontend
            │     ├── eng-database
            │     ├── eng-ai
            │     ├── eng-security
            │     └── eng-devops
            └── QA Lead
```

## Delegation Rules

1. **Vertical delegation only.** CTO delegates to PM Lead, Engineering Lead, and QA Lead.
   Leads delegate to their domain agents. Skipping a tier requires explicit CTO approval.

2. **Horizontal consultation is fine; binding decisions are not.** A domain PM can ask
   Engineering Lead "is this feasible?" but cannot task engineers directly without
   Engineering Lead routing it.

3. **Conflict resolution.** When two agents disagree:
   - Product vs. engineering: Engineering Lead and PM Lead resolve together
   - If unresolved: CTO decides
   - If architectural: CTO decides with founder sign-off

4. **Change propagation.** When a decision affects multiple modules, PM Lead coordinates
   the cross-module impact. Domain PMs update their specs accordingly.

5. **No unilateral cross-domain changes.** An engineer must not modify another module's
   API contract without the owning PM's spec update and Engineering Lead approval.

6. **Security is everyone's job.** Any agent that discovers a potential security issue
   in work outside their domain MUST flag it to `eng-security` immediately.

## The Self-Answer Rule

Before escalating ANY question, every agent must check:

1. Is the answer in CLAUDE.md? → Use it. Do not ask.
2. Is the answer in the module spec? → Use it. Do not ask.
3. Is the answer in `docs/technical-preferences.md`? → Use it. Do not ask.
4. Is the answer derivable from the tech stack (Supabase docs, React Query docs, etc.)? → Answer it yourself.
5. Is it a genuine ambiguous product or architecture decision? → Escalate.

**A PM asking "what database are we using?" is a failure.** The answer is in CLAUDE.md.
**An engineer asking "should I use strict TypeScript?" is a failure.** The answer is in technical-preferences.md.

Only genuine decisions that require founder judgment should ever surface.
