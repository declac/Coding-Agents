# Directory Structure

```text
/
├── CLAUDE.md                    # Master configuration — all agents read this first
├── .claude/                     # Agent definitions, skills, hooks, docs
├── src/
│   ├── app/                     # Next.js App Router pages and layouts
│   │   ├── (auth)/              # Auth-gated routes
│   │   ├── api/                 # API route handlers
│   │   └── [module]/            # One folder per module (shop-floor, orders, etc.)
│   ├── components/
│   │   ├── ui/                  # shadcn/ui primitives (do not edit directly)
│   │   └── [module]/            # Module-specific components
│   ├── lib/
│   │   ├── supabase/            # Supabase client, types, helpers
│   │   ├── clerk/               # Clerk auth helpers
│   │   ├── anthropic/           # Anthropic client, prompt builders
│   │   └── utils/               # Shared utilities
│   ├── hooks/                   # React Query hooks (one file per data domain)
│   ├── stores/                  # Zustand stores (one file per client-state domain)
│   └── types/                   # Shared TypeScript types and Zod schemas
├── supabase/
│   ├── migrations/              # Ordered SQL migration files
│   ├── seed/                    # Seed data scripts
│   └── functions/               # Supabase Edge Functions
├── design/
│   ├── feature-board.md         # Master feature list with MVP/Planned/Post-MVP tags
│   ├── specs/                   # Feature specs (one file per ticket or feature group)
│   │   └── [module]/            # e.g. specs/shop-floor/SF-001-job-execution.md
│   └── adr/                     # Architecture Decision Records
├── docs/
│   ├── security-checklist.md    # 20-item security requirements
│   ├── design-system.md         # Design tokens, color palette, component patterns
│   └── api/                     # API documentation (auto-generated preferred)
├── tests/
│   ├── unit/                    # Vitest unit tests (mirror src/ structure)
│   └── e2e/                     # Playwright end-to-end tests
├── production/
│   ├── sprints/                 # Sprint plans (sprint-NN.md)
│   ├── milestones/              # Milestone documents
│   └── session-state/           # Ephemeral session state (gitignored)
└── tools/                       # Internal scripts, build helpers
```
