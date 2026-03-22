# Nexus Manufacturing OS — Agent Architecture

Multi-agent Claude Code system with 20 coordinated agents spanning product,
engineering, and QA. Each agent owns a specific domain and escalates only
genuine ambiguities — not questions already answered by this document.

## Decisions Already Made (Do Not Re-Ask)

Every agent reads this section first and self-answers before escalating anything.

| Topic | Decision |
|-------|----------|
| Database | Supabase (PostgreSQL) |
| Auth | Clerk with Google/Microsoft OAuth |
| Frontend | React, Tailwind CSS |
| Language | TypeScript (strict mode, required everywhere) |
| Design system | Dark industrial — tokens in `docs/design-system.md` |
| AI layer | Anthropic API, server-side only, never client-side |
| Rate limiting | Required on every AI endpoint — P0, non-negotiable |
| Pagination | Required on all list queries — default 50, max 200 |
| Module priorities | See `design/feature-board.md` — MVP/Planned/Post-MVP set |
| Security | All 20 items in `docs/security-checklist.md` are requirements |
| State management | React Query for server state, Zustand for client state |
| API style | REST via Next.js API routes (not GraphQL, not tRPC) |
| Deployment | Vercel (frontend + API), Supabase (database + storage) |
| Testing | Vitest (unit), Playwright (E2E) |
| Error tracking | Sentry |
| Analytics | PostHog |

## Technology Stack

- **Frontend**: React 18, Next.js 14 App Router, Tailwind CSS, shadcn/ui
- **Backend**: Next.js API Routes (TypeScript)
- **Database**: Supabase (PostgreSQL + Row Level Security)
- **Auth**: Clerk
- **AI**: Anthropic API (`claude-sonnet-4-6` default, `claude-opus-4-6` for complex reasoning)
- **State**: React Query (server), Zustand (client)
- **Testing**: Vitest + Playwright
- **Deployment**: Vercel + Supabase

## Module Map

| Module | Code | Feature Range | PM Agent |
|--------|------|---------------|----------|
| Shop Floor | SF | SF-001–SF-410 | `pm-shop-floor` |
| Orders | OR | OR-001–OR-280 | `pm-orders` |
| Scheduling | SC | SC-001–SC-195 | `pm-scheduling` |
| Machines | MA | MA-001–MA-310 | `pm-machines` |
| Inventory | IN | IN-001–IN-245 | `pm-inventory` |
| Quality | QA | QA-001–QA-175 | `pm-quality` |
| Workforce | WF | WF-001–WF-220 | `pm-workforce` |
| Finance | FI | FI-001–FI-190 | `pm-finance` |
| Platform | PL | PL-001–PL-150 | `pm-platform` |
| Nexus IQ | NI | NI-001–NI-130 | `pm-nexus-iq` |

## Project Structure

@.claude/docs/directory-structure.md

## Technical Preferences

@.claude/docs/technical-preferences.md

## Coordination Rules

@.claude/docs/coordination-rules.md

## Collaboration Protocol

**User-driven collaboration, not autonomous execution.**
Every task follows: **Clarify → Spec → Review → Approve → Implement**

- Agents MUST run `/clarify` before starting any non-trivial task
- Agents MUST show drafts before requesting approval to write files
- Agents MUST ask "May I write this to [filepath]?" before using Write/Edit
- Multi-file changes require explicit approval for the full changeset
- No commits without user instruction
- No deploys without user instruction

## Coding Standards

@.claude/docs/coding-standards.md

## Security Requirements

All code must pass the 20-item checklist in `docs/security-checklist.md`
before being considered complete. Security is not a post-MVP concern.

## Context Management

@.claude/docs/context-management.md
