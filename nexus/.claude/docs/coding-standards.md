# Coding Standards

## TypeScript

- Strict mode always (`"strict": true`)
- No `any` — use `unknown` and narrow, or define the type explicitly
- All exported functions have return types annotated
- All API request/response shapes defined as Zod schemas (source of truth)
- Types derived from Zod schemas: `type CreateJobInput = z.infer<typeof createJobSchema>`

## API Routes

Every API route must follow this structure:

```typescript
// 1. Auth check first
const { userId, orgId } = await auth()
if (!userId || !orgId) return NextResponse.json({ error: 'Unauthorized', code: 'UNAUTHORIZED' }, { status: 401 })

// 2. Input validation
const body = await request.json()
const parsed = mySchema.safeParse(body)
if (!parsed.success) return NextResponse.json({ error: 'Invalid input', code: 'VALIDATION_ERROR', details: parsed.error }, { status: 400 })

// 3. Business logic
// ...

// 4. Consistent response shape
return NextResponse.json({ data: result })
```

## React Components

- Functional components only (no class components)
- Props typed with interfaces (not inline types for reusable components)
- No prop drilling beyond 2 levels — use Zustand or React Query
- Data fetching only in hooks (`src/hooks/`) — never in components directly
- Loading and error states always handled explicitly

## Supabase Queries

- Use typed client: `createClient<Database>()` with generated types
- All mutations return the updated row (`select()` after insert/update)
- Errors always checked — never ignore Supabase error returns
- RLS is the security layer — trust it, do not re-implement it in application code

## Testing Requirements

- Every API route has at least one integration test
- Every utility function has unit tests
- E2E tests cover the critical happy paths per module
- Tests run on every PR via CI

## Documentation

- All API routes have a comment block documenting: method, path, auth required, request shape, response shape
- All Zustand stores have a comment explaining what state they own and why it's client-side
- Architecture decisions recorded in `design/adr/`
