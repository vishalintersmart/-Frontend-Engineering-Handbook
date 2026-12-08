# Universal Database, API & Backend Engineering Standard

**Document type:** Reusable backend and data engineering standard  
**Applies to:** PHP, Laravel, Node.js, Express, NestJS, Supabase, PostgreSQL, MySQL, REST APIs, webhooks, background jobs and service integrations  
**Purpose:** Establish consistent practices for backend architecture, database design, API contracts, data integrity, security, reliability, testing and maintainability.

---

## 1. Core backend principles

- Design around clear business requirements and data ownership.
- Keep business rules on trusted server-side systems.
- Treat every request and external integration as untrusted.
- Enforce authentication and authorization at the backend boundary.
- Validate inputs and use safe database access patterns.
- Preserve data integrity through constraints and transactions.
- Design APIs with explicit contracts and predictable errors.
- Keep services modular without unnecessary abstraction.
- Make failures observable and recoverable.
- Protect secrets and sensitive data.
- Test success, failure, boundary and permission scenarios.
- Measure performance before optimizing.
- Document important decisions and update Graphify when architecture changes.

The backend is not complete because an endpoint returns HTTP 200. It is complete when it enforces the correct business rules, protects data, handles failure and is verified against its acceptance criteria.

---

## 2. Backend discovery and architecture

Before implementation, identify:

- Application responsibilities
- Existing frontend and backend boundaries
- User roles and permission model
- Core entities and relationships
- Data ownership and tenant boundaries
- Required APIs and integrations
- Authentication and session strategy
- Background processing requirements
- File and media handling
- Expected data volume and usage patterns
- Hosting, runtime and deployment constraints
- Backup, retention and recovery requirements

### Architecture decisions

Document major decisions such as:

- Monolith, modular monolith or services
- API style and versioning
- Database choice
- ORM/query approach
- Authentication provider
- Authorization model
- File storage provider
- Queue and scheduler
- Caching approach
- Observability and error reporting
- Migration and deployment strategy

Do not introduce microservices, queues, caching layers or additional infrastructure without a real requirement and a clear operational reason.

---

## 3. Backend project structure

Follow the framework's established conventions. Keep responsibilities clear.

A conceptual structure may look like:

```text
backend/
├── src/
│   ├── controllers/
│   ├── routes/
│   ├── middleware/
│   ├── validators/
│   ├── services/
│   ├── repositories/
│   ├── models/
│   ├── policies/
│   ├── jobs/
│   ├── events/
│   ├── listeners/
│   ├── integrations/
│   ├── resources/
│   └── shared/
├── database/
│   ├── migrations/
│   ├── seeders/
│   └── factories/
├── tests/
│   ├── unit/
│   ├── integration/
│   └── feature/
├── docs/
├── .env.example
└── README.md
```

This is a conceptual guide, not a requirement to recreate every folder in every framework. Use the project's conventions and avoid empty or unnecessary layers.

### Responsibility boundaries

- **Routes:** Map HTTP methods and paths to handlers.
- **Controllers/handlers:** Coordinate request and response flow; keep them thin.
- **Validators/schemas:** Validate request data and shape.
- **Services/use cases:** Implement business operations and orchestration.
- **Repositories/data access:** Encapsulate complex persistence queries when useful.
- **Models/entities:** Represent domain and persistence concepts appropriately.
- **Policies/authorization:** Decide whether an actor may perform an action.
- **Jobs/workers:** Execute asynchronous work.
- **Integrations:** Encapsulate communication with external systems.
- **Resources/serializers:** Control the data returned to clients.

Do not create a service/repository abstraction for every trivial operation automatically. Add layers when they improve clarity, testability or change isolation.

---

## 4. API contract design

Define API behavior before or alongside implementation.

For each endpoint, document:

- Stable endpoint path
- HTTP method
- Purpose
- Authentication requirement
- Authorization rule
- Request headers
- Path/query/body parameters
- Validation constraints
- Success response shape
- Error response shape
- Status codes
- Pagination/filter/sort behavior
- Rate limits where relevant
- Side effects
- Idempotency expectations
- Related requirement and tests

### HTTP semantics

Use methods consistently:

- `GET` — retrieve data; must not perform state-changing actions.
- `POST` — create or execute a non-idempotent operation unless designed otherwise.
- `PUT` — replace a resource representation where appropriate.
- `PATCH` — partially update a resource.
- `DELETE` — delete or deactivate a resource according to documented semantics.

Choose status codes accurately. Common examples:

- `200` — successful request with response body
- `201` — resource created
- `202` — accepted for asynchronous processing
- `204` — successful request with no response body
- `400` — malformed or invalid request
- `401` — authentication required or invalid
- `403` — authenticated but not permitted
- `404` — resource not found or intentionally concealed
- `409` — state conflict
- `422` — semantically invalid input where the API convention uses it
- `429` — rate limit exceeded
- `500` — unexpected server error
- `502` / `503` / `504` — relevant upstream or availability failures

Do not return `200` for every outcome.

### Response consistency

Use a consistent response contract. Example:

```json
{
  "success": true,
  "data": {
    "id": "resource-id"
  },
  "message": "Resource retrieved successfully"
}
```

Example error:

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Please correct the highlighted fields",
    "fields": {
      "email": ["Enter a valid email address"]
    }
  }
}
```

These are illustrative formats. Follow the project's existing API contract if one is already established. Do not break existing consumers by changing response shapes without versioning or an approved migration plan.

---

## 5. API versioning and compatibility

- Establish a versioning strategy when the API is consumed independently or externally.
- Avoid breaking response and request changes without coordination.
- Add fields in a backward-compatible way where possible.
- Do not silently change field meaning, units or nullability.
- Document deprecated fields and a removal plan.
- Keep frontend and backend contracts synchronized.
- Use generated API types or schemas where the stack supports them.
- Test old consumers when compatibility is required.

Do not introduce versioning complexity for a private internal API unless there is a genuine need.

---

## 6. Request validation and data normalization

- Validate request bodies, path parameters, query parameters, headers and uploaded metadata.
- Use explicit schemas or framework validation.
- Enforce type, format, length, range, enum and cross-field rules.
- Validate nested objects and arrays.
- Reject unexpected fields when appropriate for the contract.
- Normalize values consistently where business rules permit.
- Trim text where intended, without silently changing meaningful user input.
- Validate identifiers and resource ownership.
- Enforce request size and pagination limits.
- Use the approved field-validation checklist for user-facing forms.
- Repeat critical validation on the server even if the frontend validates.

Validation should be deterministic and testable. Avoid broad, vague regular expressions that reject valid names, international characters or legitimate business data.

---

## 7. Database schema design

Design the schema around real entities, relationships, access patterns and data lifecycle.

### Entity design

For each entity, identify:

- Purpose
- Primary key
- Required and optional attributes
- Data types and maximum lengths
- Relationships
- Unique constraints
- Foreign keys
- Indexes
- Created/updated timestamps
- Soft-delete or archival behavior, if required
- Data sensitivity and retention
- Ownership and tenant scope

### Data modeling principles

- Normalize transactional data where appropriate.
- Avoid duplicated facts that can drift.
- Denormalize only for a measured or clear use case.
- Use appropriate numeric precision for currency and quantities.
- Store timestamps consistently, usually in UTC, and display in the user's intended timezone.
- Choose explicit nullability rules.
- Use database constraints to protect invariants.
- Avoid storing multiple unrelated values in one field.
- Use stable identifiers and avoid exposing sequential internal IDs when that creates risk.
- Define deletion behavior deliberately: restrict, cascade, soft delete or archive.

### Relationships

Use appropriate foreign keys and cardinality:

- One-to-one
- One-to-many
- Many-to-many through a junction table

Do not rely only on application code to preserve relationships when the database can enforce them safely.

### Indexing

- Index columns used frequently in joins, filters and sorting.
- Consider composite indexes based on actual query patterns and column order.
- Avoid adding indexes indiscriminately.
- Review query plans for expensive queries.
- Consider the write and storage cost of each index.
- Verify that unique indexes match the intended business rule.

---

## 8. Database migrations and schema changes

All schema changes must be tracked through the project's migration mechanism.

- Do not make undocumented manual production schema changes.
- Make migrations deterministic and reviewable.
- Consider existing data before adding non-null columns or constraints.
- Use staged/backfill strategies for large or risky changes.
- Preserve compatibility during rolling deployments where needed.
- Include rollback behavior when it is safe and meaningful.
- Do not assume every destructive migration can be reversed.
- Back up before risky production changes.
- Test migrations against realistic data volume where appropriate.
- Verify application behavior after migration.

### Migration safety

Before running a migration:

1. Inspect the migration code.
2. Identify affected tables, rows and constraints.
3. Check whether it drops, truncates, rewrites or transforms data.
4. Confirm backup and recovery readiness.
5. Confirm the target environment.
6. Obtain explicit approval for destructive or production changes.

Never run destructive SQL or migrations against production without explicit authorization.

---

## 9. Transactions and data integrity

Use database transactions when a business operation must succeed or fail as a unit.

Examples:

- Creating an order and its line items
- Updating balances and recording a ledger entry
- Approving a request and updating related status
- Creating related records across multiple tables

Rules:

- Keep transactions as short as practical.
- Avoid slow external network calls inside database transactions.
- Handle rollback and exceptions correctly.
- Use constraints to prevent invalid states.
- Consider concurrency and isolation behavior.
- Use locking or optimistic concurrency where needed.
- Make retry behavior safe.
- Avoid duplicate processing when requests are repeated.

For financial or balance-like operations, use an auditable ledger or equivalent design where appropriate; do not rely only on overwriting a current balance without history if the business requires traceability.

---

## 10. Authentication and authorization

- Use a maintained authentication framework or provider.
- Store password hashes using approved secure algorithms.
- Protect password reset and verification flows.
- Use secure session or token handling.
- Enforce rate limits on authentication endpoints.
- Rotate or invalidate sessions/tokens when appropriate.
- Enforce permissions on every protected backend operation.
- Check resource ownership and tenant boundaries.
- Deny by default.
- Avoid trusting client-provided role, owner or permission fields.
- Test unauthorized and forbidden access explicitly.
- Keep authorization rules centralized or consistently reusable.

A frontend route guard or hidden button is not backend security.

---

## 11. Multi-tenant and role-based data isolation

For applications with teams, organizations, clients or tenants:

- Define the tenant boundary explicitly.
- Derive tenant identity from a trusted authenticated context.
- Scope every relevant query and mutation to that tenant.
- Validate ownership on nested resources.
- Prevent cross-tenant search, export, reporting and file access.
- Apply tenant restrictions to background jobs and integrations.
- Test with at least two separate test tenants.
- Verify that changing an ID in a request cannot reveal another tenant's data.

For role-based systems:

- Map permissions to approved roles and actions.
- Keep role assignment privileged.
- Verify both positive and negative access.
- Do not add new roles without owner approval if the project has a fixed role model.

---

## 12. SQL and ORM usage

- Use parameterized queries and safe query builders.
- Avoid raw SQL string concatenation with untrusted input.
- Escape identifiers only through supported safe mechanisms; preferably allowlist dynamic identifiers.
- Select only required columns.
- Avoid N+1 query patterns.
- Use eager loading deliberately.
- Paginate large collections.
- Use database transactions for multi-step invariants.
- Inspect generated SQL for complex queries.
- Avoid using an ORM in ways that obscure expensive queries.
- Keep raw SQL documented and tested.

ORM usage does not automatically make an application safe or performant.

---

## 13. Error handling and response safety

- Use centralized error handling where supported.
- Return consistent error response shapes.
- Map expected business errors to appropriate status codes.
- Do not expose stack traces, SQL, file paths, tokens or environment values.
- Log enough context for diagnosis without logging secrets or unnecessary personal data.
- Distinguish validation, authentication, authorization, not-found, conflict and unexpected errors.
- Avoid swallowing exceptions silently.
- Ensure failed transactions roll back.
- Return correlation/request IDs where useful.
- Do not leak whether a protected resource exists if the security policy requires concealment.

---

## 14. Background jobs, queues and scheduled tasks

Use asynchronous processing when work is slow, retryable or not required to complete the immediate request.

Examples:

- Email and notification delivery
- Report generation
- Large imports/exports
- Media processing
- Scheduled summaries
- External service synchronization

Requirements:

- Define job payloads clearly.
- Avoid storing unnecessary sensitive data in job payloads.
- Make jobs idempotent where possible.
- Configure retry count and backoff.
- Handle permanent failures and dead-letter behavior where supported.
- Prevent duplicate scheduled execution.
- Record job status and failures.
- Set execution timeouts and resource limits.
- Monitor queue depth and stuck jobs.
- Ensure permissions and tenant scope are revalidated during execution.

A job being queued does not mean the business operation completed. Expose pending, success and failure states appropriately.

---

## 15. Webhooks and external integrations

- Verify webhook signatures using the provider's supported method.
- Validate timestamps and replay protections where available.
- Make event processing idempotent.
- Store event IDs or deduplication keys when appropriate.
- Respond quickly and process lengthy work asynchronously.
- Handle retries and out-of-order events.
- Validate external payload schemas.
- Use explicit timeouts.
- Apply bounded retries with backoff.
- Do not retry non-idempotent operations blindly.
- Protect integration credentials.
- Log event references, not secret values or full sensitive payloads.
- Define behavior when the external service is unavailable.

For outbound requests, validate destination URLs and prevent server-side request forgery (SSRF). Do not let arbitrary user-supplied URLs reach internal services or metadata endpoints.

---

## 16. Rate limiting and resource protection

Apply appropriate limits to:

- Login and password reset
- OTP and verification
- Search and expensive queries
- File uploads
- Bulk actions
- Exports and report generation
- Public APIs
- Webhook processing
- Resource-intensive operations

Use bounded pagination and request sizes. Prevent unbounded loops, expensive regular expressions and uncontrolled fan-out to external services.

Rate limits should account for user identity, IP, tenant and operation risk where appropriate. Avoid relying on IP alone for authenticated systems.

---

## 17. Caching and consistency

Cache only when the benefit is understood and correctness can be maintained.

Define:

- What is cached
- Cache key
- Tenant/user scope
- Expiry/TTL
- Invalidation strategy
- Behavior on cache failure
- Whether stale data is acceptable

Rules:

- Never share private user data through a public cache key.
- Avoid caching authorization decisions longer than appropriate.
- Invalidate affected cache entries after mutations.
- Consider race conditions and stale reads.
- Do not use cache as the only source of durable data.
- Measure before adding a cache layer.

---

## 18. File and object storage

- Store files in an approved storage system.
- Keep private files private.
- Use authorization for downloads.
- Generate safe storage names.
- Validate file type, size and content.
- Prevent path traversal and overwrite.
- Avoid executing uploaded content.
- Use short-lived signed URLs where appropriate.
- Restrict bucket/container permissions.
- Define retention and deletion behavior.
- Protect backups and exports.
- Do not expose storage credentials in frontend code.

---

## 19. Technology-specific guidance

### PHP and Laravel

- Follow Laravel conventions for routes, controllers, requests, services, models, policies and migrations.
- Use Form Requests or equivalent validation for complex request rules.
- Use policies/gates for authorization.
- Use Eloquent safely and inspect complex query behavior.
- Use `$wpdb->prepare()` only in WordPress contexts; Laravel database access should use parameter binding/query builder.
- Protect mass assignment with explicit fillable/guarded strategy.
- Use transactions for multi-record business operations.
- Keep `.env` outside version control.
- Disable debug mode in production.
- Use queues and scheduler only with monitoring and retry policies.
- Test policies, validation, migrations, jobs and API responses.

### Node.js

- Use a maintained, supported runtime version.
- Validate request schemas at the application boundary.
- Handle rejected promises and asynchronous errors.
- Use safe parameterized database access.
- Set request, body and upload limits.
- Avoid blocking the event loop with CPU-heavy work.
- Use worker processes or queues for heavy tasks where justified.
- Configure graceful shutdown and connection cleanup.
- Keep secrets server-side.
- Use structured logging with redaction.
- Test concurrency and failure handling where relevant.

### Supabase

- Treat the Supabase project URL and publishable/anon key as client-exposable configuration only when the project is correctly secured by policies.
- Never expose the service-role key or other privileged secrets in frontend code.
- Enable and verify Row Level Security (RLS) on tables exposed to client access.
- Write policies for SELECT, INSERT, UPDATE and DELETE according to actual permissions.
- Test policies using separate user accounts and roles.
- Do not assume RLS is correct merely because it is enabled.
- Review Storage bucket policies and object access.
- Use Edge Functions or trusted backend services for privileged operations.
- Validate inputs inside privileged functions.
- Restrict service-role usage to trusted server environments.
- Review database functions and `SECURITY DEFINER` behavior carefully.
- Keep migrations and schema changes version-controlled.
- Test tenant isolation and unauthorized access.

### PostgreSQL and MySQL

- Use correct data types, constraints and indexes.
- Use transactions and safe isolation behavior.
- Review query plans for slow queries.
- Configure connection pooling appropriately.
- Restrict network exposure and database privileges.
- Back up and test restoration.
- Manage schema changes through migrations.
- Avoid storing currency in floating-point types where exact decimal arithmetic is required.
- Define timezone handling consistently.

---

## 20. Testing strategy

### Unit tests

Test isolated business rules:

- Calculations
- Validation
- State transitions
- Permission decisions
- Data transformations
- Utility behavior

### Integration tests

Test interactions between:

- Application and database
- Services and repositories
- API and authentication
- Queue and worker
- Webhook and event processing
- External integrations using controlled test doubles or sandbox environments

### API/feature tests

Test:

- Valid request
- Invalid request
- Missing authentication
- Insufficient permission
- Resource not found
- Resource owned by another user/tenant
- Boundary values
- Duplicate request
- Concurrent update where relevant
- Upstream service failure
- Database failure/rollback
- Rate limit behavior
- Correct status and response shape

### Migration tests

- Apply migrations to a clean database.
- Apply migrations to representative existing data.
- Verify constraints and indexes.
- Verify application compatibility.
- Test rollback only where supported and safe.

Do not use production data in tests unless explicitly approved and appropriately protected.

---

## 21. Backend performance

- Measure slow endpoints and database queries.
- Avoid N+1 queries.
- Select only necessary fields.
- Paginate and bound result sets.
- Add indexes based on query plans.
- Use connection pooling appropriately.
- Avoid long-running synchronous requests.
- Move appropriate work to queues.
- Set external request timeouts.
- Use bounded retries and circuit-breaking patterns where justified.
- Cache only with correct scope and invalidation.
- Monitor memory, CPU, queue depth, error rate and latency.
- Avoid premature micro-optimization.

Define endpoint performance targets based on business needs and actual workload. Record the environment, data volume and test conditions for benchmark results.

---

## 22. Observability and operational readiness

A production backend should provide enough information to diagnose failures without exposing sensitive data.

- Use structured logs.
- Include correlation/request IDs.
- Track error rate and response latency.
- Monitor database connection health.
- Monitor queue health and job failures.
- Monitor external integration failures.
- Track relevant business events where appropriate.
- Redact secrets and sensitive fields.
- Define alert thresholds and ownership.
- Keep logs access-controlled and retention-limited.
- Document health checks and readiness checks.

Do not create noisy alerts for events that do not require action.

---

## 23. Documentation requirements

Maintain appropriate backend documentation:

- `ARCHITECTURE.md`
- `API_CONTRACTS.md`
- `DATA_MODEL.md`
- `DATABASE_MIGRATIONS.md` where useful
- `INTEGRATIONS.md`
- `SECURITY_REVIEW.md`
- `DEPLOYMENT_AND_ROLLBACK.md`
- `TEST_PLAN.md`

Document:

- Endpoint contracts
- Authentication and permission rules
- Entity relationships
- Important business invariants
- External service behavior
- Environment variables by name, never secret value
- Migration and rollback constraints
- Queue/scheduler operation
- Operational dependencies

Update Graphify when endpoints, entities, relationships, services, jobs, permissions, integrations or architecture materially change. Verify the update.

---

## 24. Backend review checklist

### Architecture

- [ ] Responsibilities and boundaries are clear.
- [ ] Business rules are implemented server-side.
- [ ] No unnecessary infrastructure or abstractions.
- [ ] Existing project conventions are followed.

### API

- [ ] Contract is documented.
- [ ] HTTP methods and status codes are correct.
- [ ] Validation is enforced.
- [ ] Errors are consistent and safe.
- [ ] Pagination and limits are bounded.
- [ ] Compatibility is considered.

### Database

- [ ] Schema and relationships are appropriate.
- [ ] Constraints protect important invariants.
- [ ] Queries are parameterized.
- [ ] Indexes are justified.
- [ ] Transactions protect multi-step operations.
- [ ] Migrations are safe and reviewed.

### Security

- [ ] Authentication is verified.
- [ ] Authorization is enforced server-side.
- [ ] Tenant/resource isolation is tested.
- [ ] Secrets are protected.
- [ ] Rate and resource limits are applied.
- [ ] Uploads and integrations are secured.
- [ ] Errors/logs do not leak sensitive data.

### Reliability

- [ ] External calls have timeouts.
- [ ] Retry behavior is bounded and safe.
- [ ] Jobs are observable and appropriately idempotent.
- [ ] Failure paths are tested.
- [ ] Backup and recovery implications are known.

### Testing and performance

- [ ] Unit tests cover important business rules.
- [ ] Integration/API tests cover critical paths.
- [ ] Negative and permission tests are present.
- [ ] Migrations are tested.
- [ ] Slow queries and endpoints are reviewed.
- [ ] Actual benchmark conditions are documented.

---

## 25. Claude Code execution instructions

When building or changing backend functionality:

1. Read root `CLAUDE.md` and applicable backend, security, QA and project standards.
2. Read project status and query Graphify for related requirements, endpoints, services, entities and files.
3. Inspect existing routes, controllers, services, models, migrations, policies and tests.
4. Confirm the approved business rule and acceptance criteria.
5. Identify data integrity, authorization, tenant isolation and failure risks.
6. Plan the smallest maintainable implementation.
7. Implement validation, business logic, persistence and response behavior.
8. Add or update tests for success, negative, boundary and permission cases.
9. Inspect the actual diff and run relevant checks.
10. Update API/data/architecture documentation and Graphify when verified changes warrant it.
11. Record actual test results and exact next steps in project status.

### Stop and request approval before

- Destructive production database changes
- Data deletion or irreversible transformations
- Changes to authentication or role models
- Changes to tenant/data isolation rules
- Production credential or infrastructure changes
- Breaking API contract changes
- Enabling privileged service keys or exposing sensitive data
- Sending real customer notifications or triggering real payments

Never claim a migration, test, API call, security check or deployment succeeded unless the result was actually verified.

---

## 26. Definition of done

A backend feature is complete only when:

- It satisfies an approved requirement.
- Its API contract is consistent and documented where needed.
- Input validation and server-side authorization are enforced.
- Data integrity is protected.
- Error and failure behavior is handled.
- Sensitive data and secrets are protected.
- Relevant unit, integration and API tests pass.
- Performance is reasonable for the expected workload.
- Operational behavior is observable.
- Documentation and Graphify reflect verified changes.
- Deployment and migration implications are understood.

**Core principle:** Build backend systems that protect data, enforce business rules, behave predictably under failure and remain understandable as the product grows.
