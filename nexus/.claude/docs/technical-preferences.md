# Technical Preferences

## Stack (Locked)

- **Frontend**: React 18 + Next.js 14 App Router
- **Styling**: Tailwind CSS + shadcn/ui (dark industrial theme)
- **Language**: TypeScript strict mode — `"strict": true` in tsconfig, no exceptions
- **Database**: Supabase (PostgreSQL + RLS + Realtime)
- **Auth**: Clerk — all protected routes use `auth()` from `@clerk/nextjs/server`
- **AI**: Anthropic API — `claude-sonnet-4-6` default, `claude-opus-4-6` for complex tasks
- **State**: React Query (server state), Zustand (client-only state)
- **Testing**: Vitest (unit + integration), Playwright (E2E)

## Naming Conventions

- **Files**: `kebab-case.ts` / `kebab-case.tsx`
- **Components**: `PascalCase` React function components
- **Hooks**: `use-kebab-case.ts`, exported as `useKebabCase`
- **API routes**: `route.ts` inside Next.js App Router folders
- **DB tables**: `snake_case` (PostgreSQL convention)
- **TypeScript types/interfaces**: `PascalCase`
- **Zod schemas**: `camelCaseSchema` (e.g., `createJobSchema`)
- **Environment variables**: `SCREAMING_SNAKE_CASE` with module prefix (e.g., `NEXUS_ANTHROPIC_API_KEY`)

## API Patterns

- All API routes validate input with Zod before touching the DB
- All API routes check auth with Clerk before any business logic
- All list endpoints paginate — `?page=1&limit=50` (max 200)
- All AI endpoints rate-limit per user/org — use Upstash Redis or Supabase RLS
- Return consistent error shape: `{ error: string, code: string, details?: unknown }`

## Database Patterns

- All tables have: `id uuid DEFAULT gen_random_uuid()`, `created_at`, `updated_at`
- All tables have RLS enabled — never disable
- Use `updated_at` trigger (standard Supabase trigger function)
- Foreign keys always have explicit `ON DELETE` behavior
- Indexes on all foreign keys and common filter columns
- No direct DB access from client — always go through API routes

## Component Patterns

- All data fetching via React Query hooks in `src/hooks/`
- No `useEffect` for data fetching — use React Query
- Form state via `react-hook-form` + Zod resolver
- Loading states: skeleton components, not spinners where possible
- Error states: inline error messages, not alerts/toasts for form errors

## Performance Budgets

- **Target**: < 3s initial load on 4G (Vercel Edge)
- **Bundle**: < 500KB gzipped per route chunk
- **API**: < 500ms p95 response time for non-AI routes
- **AI routes**: < 30s timeout, streaming preferred for long outputs

## Forbidden Patterns

- No `any` type — use `unknown` and narrow, or define the type
- No hardcoded secrets or API keys — all via environment variables
- No direct Anthropic API calls from client components
- No disabling RLS on Supabase tables
- No `console.log` in production code — use structured logging
- No raw SQL strings — use Supabase query builder or tagged template literals
- No `useEffect` for server data — use React Query

## Allowed Libraries

See `package.json`. Do not add dependencies without Engineering Lead approval.
