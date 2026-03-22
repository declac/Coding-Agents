---
name: sprint-plan
description: "Generates a new Nexus sprint plan or updates an existing one. Pulls from feature board priority order, current sprint state, and Engineering Lead capacity input."
argument-hint: "[sprint number or 'next']"
user-invocable: true
allowed-tools: [Read, Glob, Grep, Write, Edit]
---

When this skill is invoked:

1. **Load sprint state** — Read all files under `production/sprints/`. Identify the highest sprint number and its status (active, complete, or draft). If argument is `next`, target sprint N+1.

2. **Load feature board** — Read `design/feature-board.md`. Collect all MVP items that are not yet `Done` or `In Progress` in any existing sprint. Preserve priority order as listed on the board.

3. **Check blocking dependencies** — For each candidate task, inspect its spec file (if it exists) for the Dependencies section. Flag any task whose dependency is not yet complete. Do not schedule blocked tasks unless the blocker is also in this sprint and ordered first.

4. **Draft sprint document** — Compose the sprint plan in memory before writing anything. Use this structure:

   ```
   # Sprint [N] — [YYYY-MM-DD] to [YYYY-MM-DD]

   ## Goal
   [1-2 sentences describing what the sprint delivers and why it matters.]

   ## Tasks
   | ID | Task | Owner | Estimate | Dependencies | Status |
   |----|------|-------|----------|--------------|--------|

   ## Risks
   | Risk | Probability | Impact | Mitigation |
   |------|-------------|--------|------------|

   ## Notes
   [Capacity assumptions, carryover from previous sprint, etc.]
   ```

5. **Apply sizing** — Estimate each task using: S = 0.5 day, M = 1 day, L = 2 days, XL = 3 days. Sum all estimates. Reserve 20% of total capacity for bugs and unplanned work. If the sum exceeds available capacity after buffer, cut lowest-priority tasks first.

6. **Flag overflow items** — List any MVP items that could not fit. For each, explain why (blocked, over capacity, or dependency not ready).

7. **Request approval** — Show the full draft in conversation. Ask "May I write this to `production/sprints/sprint-[NN].md`?" and wait for confirmation before writing.

8. **Write the file** — Write the approved plan to `production/sprints/sprint-[NN].md` using zero-padded sprint number (e.g., `sprint-03.md`).

## Output Format

Sprint plan written to `production/sprints/sprint-NN.md`. In conversation: overflow items list (or "All MVP items fit.") and any capacity assumptions made.
