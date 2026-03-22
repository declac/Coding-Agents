---
name: code-review
description: "Reviews Nexus TypeScript/React code for correctness, standards compliance, security, and maintainability. Use before any PR merge."
argument-hint: "[path to file or directory]"
user-invocable: true
allowed-tools: [Read, Glob, Grep]
---

When this skill is invoked:

1. **Read the target** — If given a file path, read it. If given a directory, glob for `**/*.ts`, `**/*.tsx` and read each file. If the path does not exist, report and stop.

2. **Load standards** — Read `CLAUDE.md` and `.claude/docs/coding-standards.md`. Use these as the authoritative rule source throughout.

3. **Check TypeScript standards** — For each file:
   - No `any` type. Flag every instance; suggest the correct type or `unknown`.
   - All exported functions must have explicit return types.
   - API request/response shapes must use Zod schemas, not raw type assertions.
   - Flag violations with the line reference and a corrective suggestion.

4. **Check API route standards** (skip if no route files) — For each API route handler:
   - Auth check is the first operation before any DB call.
   - Zod validation runs before any DB access.
   - All error responses use a consistent shape: `{ error: string, code?: string }`.
   - List endpoints include pagination (cursor or offset+limit).
   - No environment secrets accessed via hardcoded strings — must use `process.env` with a named constant.

5. **Check React standards** (skip if no `.tsx` files) — For each component:
   - Server state fetched with React Query (`useQuery`, `useMutation`), not bare `useEffect`.
   - Functional components only — no class components.
   - Loading and error states are explicitly rendered (not silently swallowed).
   - Prop drilling must not exceed 2 levels; flag deeper chains and suggest context or colocated state.

6. **Check security** — Scan for:
   - **SEC-01**: Every route/action confirms authenticated session before proceeding.
   - **SEC-09**: All user input passes through a Zod schema before use.
   - **SEC-16**: No API keys, tokens, or secrets appear as string literals.
   - Flag each violation with severity: HIGH or CRITICAL.

7. **Check code quality** — Flag the following as code smells:
   - Magic numbers or magic strings (suggest named constants).
   - Functions longer than 50 lines (suggest extraction).
   - Nesting deeper than 3 levels (suggest early returns or extraction).
   - Obvious copy-paste duplication across files (suggest shared utility).

8. **Produce review report** — Aggregate all findings and issue a verdict.
   - APPROVED: No blocking issues.
   - APPROVED WITH SUGGESTIONS: No blocking issues, but improvements recommended.
   - CHANGES REQUIRED: One or more blocking issues (any FAIL-level finding).

## Output Format

```
## Code Review: [filename or directory]

**Verdict: APPROVED | APPROVED WITH SUGGESTIONS | CHANGES REQUIRED**

### TypeScript Standards
- [PASS/FAIL] [file:line]: ...

### API Route Standards
- [PASS/FAIL] [file:line]: ...

### React Standards
- [PASS/FAIL] [file:line]: ...

### Security
- [PASS/HIGH/CRITICAL] [file:line]: ...

### Code Quality
- [PASS/SUGGESTION] [file:line]: ...

### Summary
[Required changes listed first. Suggestions listed second. Praise anything notably well-done.]
```
