# Context Management

## File-Backed State

**The file is the memory, not the conversation.** After each significant milestone:

- Spec approved and written → write to `design/specs/[module]/[ticket].md`
- Architecture decision made → write to `design/adr/ADR-NNN.md`
- Implementation complete → update session state

Maintain `production/session-state/active.md` as a living checkpoint. Update it
after each significant milestone. After any disruption (compaction, crash, `/clear`),
read the state file first.

## The Self-Answer Check (Run Before Every Task)

Every agent runs this before doing any non-trivial work:

1. Read CLAUDE.md — self-answer everything possible
2. Read the relevant module spec if it exists
3. For each piece of info needed:
   - In CLAUDE.md? → Use it.
   - In feature board / existing spec? → Use it.
   - In technical-preferences.md? → Use it.
   - Genuine ambiguous decision? → Add to questions list (P0 or P1)
4. If no questions: proceed, state assumptions at top of output
5. If questions: present ONLY them, grouped by urgency

**P0**: Blocking — cannot proceed without answer.
**P1**: Important but can make reasonable assumption and flag it.

## Incremental Spec Writing

When writing multi-section specs:
1. Create file immediately with skeleton (all section headers, empty bodies)
2. Draft one section at a time in conversation
3. Write each section to file as soon as it's approved
4. Update session state after each section
5. Earlier discussion can be safely compacted after sections are written

## Subagent Delegation

Use subagents for research across many files. Subagents do not inherit
conversation history — provide full context in the prompt. Return only
summaries to the main session.

## Compaction Points

Compact proactively at ~60-70% context usage:
- After writing a section to file
- After completing a spec
- After a sprint planning session
- Before switching to a new module
