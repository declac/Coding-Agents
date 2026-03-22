---
name: schema-review
description: "Reviews a proposed Supabase database migration for correctness, RLS completeness, index coverage, and safety before it runs."
argument-hint: "[path to migration file]"
user-invocable: true
allowed-tools: [Read, Glob, Grep]
---

When this skill is invoked:

1. **Read the migration** — Read the file at the provided path in full. If the path does not exist, report the error and stop.

2. **Load schema context** — Glob `supabase/migrations/*.sql` (or equivalent) and read the most recent 3-5 migrations to understand current table structure, naming patterns, and existing RLS policies.

3. **Check standard columns** — For every `CREATE TABLE` statement, verify:
   - `id uuid DEFAULT gen_random_uuid() PRIMARY KEY` (or equivalent uuid PK)
   - `created_at timestamptz DEFAULT now() NOT NULL`
   - `updated_at timestamptz DEFAULT now() NOT NULL`
   - Flag any missing column as a CONCERN.

4. **Check RLS** — For every new table, verify the same migration contains:
   - `ALTER TABLE [name] ENABLE ROW LEVEL SECURITY;`
   - At minimum one SELECT policy
   - At minimum one INSERT, UPDATE, or DELETE policy
   - All policies scoped to `auth.jwt()->>'org_id'` or equivalent tenant filter
   - Flag missing RLS as a FAIL.

5. **Check foreign keys** — Every `REFERENCES` clause must include an explicit `ON DELETE` action (`CASCADE`, `SET NULL`, or `RESTRICT`). Implicit ON DELETE (which defaults to RESTRICT silently) must be flagged as a CONCERN.

6. **Check indexes** — Verify that:
   - Every FK column has a corresponding `CREATE INDEX`
   - Columns commonly used in WHERE clauses (`org_id`, `status`, `job_id`, `created_at`) are indexed
   - Flag missing indexes as CONCERNS with the specific column name.

7. **Check naming conventions** — Table names: snake_case, plural. Column names: snake_case. Flag violations as CONCERNS.

8. **Check for breaking changes** — Scan for `DROP COLUMN`, `ALTER COLUMN ... TYPE`, `RENAME COLUMN`, `DROP TABLE`. Each is HIGH RISK. For each found, flag as FAIL and require a documented migration plan (backward-compatible deploy strategy or maintenance window justification).

9. **Produce report** — Output a structured review. Verdict rules: any FAIL = FAIL; no FAILs but one or more CONCERNs = CONCERNS; no FAILs or CONCERNs = PASS.

## Output Format

```
## Schema Review: [filename]

**Verdict: PASS | CONCERNS | FAIL**

### Standard Columns
- [PASS/CONCERN] [table]: ...

### RLS
- [PASS/FAIL] [table]: ...

### Foreign Keys
- [PASS/CONCERN] [constraint]: ...

### Indexes
- [PASS/CONCERN] [column on table]: ...

### Naming
- [PASS/CONCERN] ...

### Breaking Changes
- [PASS/FAIL] ...

### Summary
[One paragraph. State what the migration does, what passed, and what must be addressed before running.]
```
