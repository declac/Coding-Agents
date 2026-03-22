---
name: feature-spec
description: "Writes a complete feature spec for a Nexus module ticket or feature group. Used by domain PM agents to produce implementation-ready specs."
argument-hint: "[ticket ID or feature name, e.g. SF-020 or 'job execution']"
user-invocable: true
allowed-tools: [Read, Glob, Grep, Write, Edit]
---

When this skill is invoked:

1. **Load context** — Read `CLAUDE.md`, then locate the matching entry in `design/feature-board.md`. If a ticket ID is given, search for it by ID; if a feature name, search by keyword. Also read any existing spec at `design/specs/[module]/[name].md` to avoid duplication.

2. **Self-clarify** — Before asking the user anything, answer every ambiguity from the loaded docs. Only surface questions that genuinely cannot be resolved from available context (true P0 blockers).

3. **Create spec skeleton** — Ask "May I create a skeleton at `design/specs/[module]/[name].md`?" then write the file with all section headers present and bodies empty:
   - Overview
   - User Stories
   - Acceptance Criteria
   - API Contract
   - Database Changes
   - UI Requirements
   - Edge Cases
   - Dependencies
   - Out of Scope

4. **Fill — Overview** — Draft a 2-3 sentence summary of the feature, its module, and its business purpose. Ask "May I write the Overview section to [filepath]?" then write it.

5. **Fill — User Stories** — Write stories in `As a [role], I want [action], so that [outcome]` format. Cover the primary actor and at least one admin/system actor. Ask permission, then write.

6. **Fill — Acceptance Criteria** — Write testable, unambiguous criteria as a checklist (one per line, `- [ ]`). Each criterion maps to at least one user story. Ask permission, then write.

7. **Fill — API Contract** — List every new or modified endpoint: method, path, request shape (field name, type, required), response shape, and error codes. Ask permission, then write.

8. **Fill — Database Changes** — Describe new tables, added columns, modified columns, and RLS policy stubs. Reference migration naming convention (`YYYYMMDD_description.sql`). Ask permission, then write.

9. **Fill — UI Requirements** — Describe screens, components, states (loading, empty, error, success), and any copy. Link to existing components if reused. Ask permission, then write.

10. **Fill — Edge Cases, Dependencies, Out of Scope** — Batch these three sections. Draft all three, show them together, ask "May I write Edge Cases, Dependencies, and Out of Scope to [filepath]?" then write.

11. **Report P0 questions** — After the file is complete, list any genuine ambiguities that could not be resolved. Number them. Do not include questions about tech stack already defined in `CLAUDE.md`.

## Output Format

Complete spec written to `design/specs/[module]/[ticket-or-name].md`. Finish with a numbered list of P0 open questions (or "No open questions." if none).
