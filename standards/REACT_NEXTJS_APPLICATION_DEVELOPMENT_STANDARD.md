# React / Next.js Application Development Standard

**Document type:** Reusable Claude Code project instruction  
**Applies to:** React, Next.js and Vibe-Coded web applications  
**Parent standards:** `CLAUDE_MASTER_STANDARD_HTML_TO_WORDPRESS.md` where relevant, plus project-specific requirements  
**Status:** Mandatory baseline; adapt to the selected framework version and project architecture without silently weakening security or acceptance criteria.

---

## 1. Purpose and session-start requirements

This standard applies to applications built with React and/or Next.js using Claude Code, AI-assisted/Vibe Coding workflows or conventional development.

At the beginning of every session:

1. Read the root `CLAUDE.md` and this standard.
2. Read `docs/PROJECT_STATUS.md` and the relevant architecture, requirements and design documents.
3. Consult the Graphify knowledge graph for current features, architecture, decisions, integrations, known issues and next actions.
4. Verify Ponytail is installed and active using its documented mechanism. Activate it for the session if necessary.
5. Verify the relevant frontend-design/Impeccable and `security-audit` skills are available. Use them where appropriate.
6. Inspect the repository, package scripts, dependency versions, environment configuration and existing implementation before changing code.
7. Identify the framework version and use documentation appropriate to that version. Do not assume APIs from a different Next.js or React release.
8. Do not start substantial implementation until the owner-provided requirements, supporting documents and approved references have been reviewed.

If a required skill or MCP is unavailable, report that accurately. Do not claim it was activated or used when it was not.

At session end, update Graphify and `docs/PROJECT_STATUS.md` with meaningful changes, decisions, test results, blockers and exact next steps. Never claim an update was completed unless it was actually written and verified.

---

## 2. Ponytail and Graphify are mandatory

### Ponytail

Ponytail must be active for every Claude Code session.

- Verify installation and the supported activation mechanism.
- Configure persistent activation at the appropriate user/project level where supported.
- Confirm activation at session start; do not assume it persisted.
- Apply its simplicity review before and after meaningful implementation.
- Inspect existing code before adding a component, dependency, abstraction or utility.
- Prefer the smallest complete, secure, maintainable solution.
- Avoid unnecessary packages, duplicate components, speculative abstractions and needless files.
- Do not sacrifice security, accessibility, validation, tests or maintainability for fewer lines.

### Graphify

Create and maintain a project knowledge graph containing, as applicable:

- Product purpose, requirements and user roles
- Routes, pages, layouts and user journeys
- Component hierarchy and design system
- State management and data flow
- API endpoints, schemas and integrations
- Authentication and authorization model
- Database entities and relationships
- Forms and validation rules
- Dependencies and architectural decisions
- Security controls
- Deployment environments
- Features, bugs, tests, blockers and next steps

Update the graph after meaningful feature additions, edits, removals, architecture changes, schema/API changes, integrations, security changes and bug fixes.

Use incremental updates where the installed Graphify workflow supports them. Verify graph changes. At the next session, use the graph to navigate to relevant source files; do not treat it as a substitute for checking current code.

---

## 3. Requirements-first Vibe Coding workflow

AI-generated code must be treated as proposed code that requires engineering review, not as automatically correct output.

Before implementation:

- Read the complete SRS, user stories, design files, screenshots, spreadsheets and other supporting material supplied by the owner.
- Create a requirements inventory with IDs, priority, dependencies and acceptance criteria.
- Identify user roles, permissions, core journeys, edge cases and error states.
- Identify pages/routes, reusable components, data entities, APIs and integrations.
- Identify non-functional requirements: security, accessibility, performance, browser support, privacy and deployment.
- Record unresolved questions and contradictions; ask the owner where a decision materially affects implementation.
- Separate confirmed requirements from assumptions and recommendations.
- Propose the architecture and implementation sequence before large changes.

During implementation:

- Work in small, reviewable increments.
- Build and test a vertical slice before duplicating patterns across the application.
- Inspect generated code and diffs; do not blindly accept large AI-generated changes.
- Run relevant lint, type, test and build checks after meaningful changes.
- Avoid changing unrelated functionality or content.
- Do not invent backend behavior, API responses, credentials or business rules.
- Keep the owner informed about completed work, blockers and decisions.

---

## 4. Architecture and framework selection

Choose the simplest architecture that satisfies the actual application requirements.

- Use Next.js when routing, server rendering, server-side data access, SEO, deployment model or the existing project justifies it.
- Use React with an appropriate build tool when a client-side application is sufficient.
- Do not migrate frameworks or introduce a new meta-framework without a clear requirement and owner approval.
- Document the selected framework version, rendering strategy, routing model, data access approach and deployment target.
- Follow official documentation for the installed versions.
- Avoid mixing incompatible router paradigms or framework conventions.

### Next.js App Router guidance

For projects using the App Router:

- Use the `app/` directory and route conventions consistently.
- Use layouts for shared UI and nested route structure.
- Use loading, error, not-found and route-level boundaries where appropriate.
- Use Server Components by default when they meet the requirement.
- Add `"use client"` only to components that require client-side state, event handlers, browser APIs or client-only libraries.
- Keep client boundaries as small as practical.
- Do not move an entire page to the client just to support one interactive component.
- Use Route Handlers or Server Actions according to the use case and current framework guidance.
- Keep secrets and privileged data access on the server.
- Understand caching, revalidation and dynamic rendering behavior for the installed Next.js version.
- Do not assume a fetch or route is cached; explicitly reason about the intended caching behavior.
- Avoid exposing server-only modules or environment variables to client bundles.

### Suggested project organization

Adapt to project size and the chosen architecture. Do not create empty folders or force this structure onto a small project.

```text
project/
├── public/
│   ├── images/
│   ├── icons/
│   └── fonts/
├── src/
│   ├── app/
│   │   ├── (public)/
│   │   ├── (auth)/
│   │   ├── (dashboard)/
│   │   ├── api/
│   │   ├── layout.tsx
│   │   ├── page.tsx
│   │   ├── loading.tsx
│   │   ├── error.tsx
│   │   └── not-found.tsx
│   ├── components/
│   │   ├── ui/
│   │   ├── layout/
│   │   └── shared/
│   ├── features/
│   │   └── feature-name/
│   │       ├── components/
│   │       ├── hooks/
│   │       ├── schemas/
│   │       ├── services/
│   │       └── types/
│   ├── lib/
│   ├── hooks/
│   ├── services/
│   ├── types/
│   └── styles/
├── tests/
├── docs/
├── .env.example
├── .gitignore
├── package.json
└── README.md
```

Use feature-based organization when it improves ownership and cohesion. Avoid both extremes: one giant components folder and excessive fragmentation into tiny files.

---

## 5. TypeScript and code quality

Use TypeScript for new React/Next.js projects unless the owner or existing codebase requires JavaScript.

- Enable strict type checking where compatible with the project.
- Define meaningful domain types and API contracts.
- Avoid `any`; use `unknown` and validate at trust boundaries when the type is not known.
- Avoid unsafe type assertions used to silence errors.
- Do not duplicate types unnecessarily across frontend and backend if a safe shared contract can be used.
- Validate external/API data at runtime where correctness or security requires it.
- Handle null, undefined, empty and loading states explicitly.
- Avoid deeply nested conditional logic where a clear component or function boundary is better.
- Keep functions and components focused.
- Use consistent naming and import conventions.
- Remove dead code, unused imports and debug logging before release.
- Do not suppress TypeScript, ESLint or framework warnings without understanding and documenting the reason.

Required project checks should be defined in `package.json` and documented, for example:

- `lint`
- `typecheck`
- `test`
- `build`

Use the actual scripts available in the project; do not invent successful results.

---

## 6. Design quality — senior product designer standard

All application UI must be intentionally designed, not assembled from generic AI-generated patterns.

Avoid default AI-looking treatments:

- Unnecessary eyebrow badges and decorative pill labels
- Random gradients, glows, glassmorphism and neon colors
- Generic purple/blue AI palettes without brand justification
- Arbitrary font combinations
- Repeated rounded cards for every type of content
- Excessive icons, shadows, borders and decorative blobs
- Repetitive dashboard layouts with no information hierarchy
- Overly large headings or excessive whitespace without purpose
- Generic empty states and placeholder charts
- Unnecessary animation or motion

Use the product's users, tasks, data density, brand and context to determine visual hierarchy, typography, color, spacing, grid, responsive behavior and interaction.

### Reference-first process

Before designing a major page, flow or component:

1. Tell the owner: **“Look up Refero for SaaS dashboard / login / checkout refs”** when relevant.
2. Ask the owner to share selected references/screenshots where required.
3. Study the reference's information hierarchy, layout, density, typography, spacing, states and interaction patterns.
4. Extract reusable design principles, not a pixel-for-pixel copy.
5. Record the selected references and design decisions.
6. Implement after the direction is understood.

Reference library: https://styles.refero.design/

For style direction, the owner may request references such as Linear or Stripe. Extract design principles rather than copying proprietary assets or exact layouts.

For UX flows, study appropriate patterns for onboarding, authentication, empty states, settings, data tables, filtering, checkout and error handling.

Use the installed `impeccable` skill to critique and refine the UI. Preserve approved content and functionality during design-only tasks unless the owner explicitly requests otherwise.

### Design system

Establish a consistent system before building many screens:

- Brand colors and semantic color tokens
- Typography scale and font loading
- Spacing scale
- Container and grid rules
- Breakpoints
- Border, radius and shadow tokens
- Buttons, inputs, selects, dialogs, dropdowns and feedback states
- Tables, cards, navigation and page headers
- Focus, hover, active, disabled, loading and error states

Use CSS variables or the project's token system. Avoid arbitrary one-off values when a shared token is appropriate.

---

## 7. shadcn/ui and component libraries

Use the shadcn skill/MCP and shadcn/ui where the project uses a compatible React/Next.js stack and it improves consistency and accessibility.

- Verify the installed shadcn CLI/tooling and current project configuration.
- Read the current component documentation and use the correct APIs for the installed version.
- Prefer accessible, composable components.
- Customize styles to match the approved design; do not accept the default shadcn appearance as the finished design.
- Keep component variants and tokens consistent.
- Avoid installing a second UI library that duplicates the same component responsibilities without a clear reason.
- Review generated component code rather than blindly adding every available component.
- Keep dependencies minimal.
- Do not introduce shadcn into plain static HTML or an incompatible stack merely to satisfy this standard.

---

## 8. State, forms and validation

Choose state management based on the actual complexity.

- Prefer local component state for local UI state.
- Use URL search parameters for shareable/filterable navigation state where appropriate.
- Use React context for genuinely shared, relatively stable state.
- Use a server-state/data-fetching library only when the application needs its caching, synchronization or mutation capabilities.
- Add a global state library only when justified by cross-feature state complexity.
- Avoid storing duplicate copies of the same server data in multiple state stores.
- Define clear loading, empty, success, error and retry states.
- Handle optimistic updates carefully and provide rollback/error behavior.

### Form requirements

Every form must:

- Follow the supplied Field Validation Checklist for applicable fields.
- Have explicit required/optional rules and sensible length limits.
- Validate on the client for usability and on the server for security.
- Trim surrounding whitespace where required.
- Reject whitespace-only input.
- Preserve valid Unicode and legitimate punctuation where required.
- Show accessible, specific field-level errors.
- Associate labels, help text and errors with their controls.
- Prevent duplicate submissions.
- Display loading, success and failure states.
- Preserve user input after recoverable errors where appropriate.
- Work with keyboard and mobile input.
- Validate uploads by content/type, size, authorization and safe storage rules.
- Never trust client-side validation as a security boundary.

Use an established schema validation library only when appropriate to the stack and requirements. Keep frontend and backend validation rules aligned without assuming that sharing a schema removes the need for server-side validation.

---

## 9. Backend and API integration

The backend may be Next.js server code, Laravel/PHP, Supabase or another approved service. Choose based on project requirements and document the boundary.

### API contracts

- Document endpoints, methods, request/response schemas, authentication, authorization and error formats.
- Use consistent response and error handling.
- Validate incoming request data on the server.
- Return appropriate HTTP status codes.
- Do not expose stack traces, secrets or internal database details.
- Handle timeouts, network failures, retries and rate limits deliberately.
- Do not retry non-idempotent actions blindly.
- Avoid trusting client-supplied role, user ID, price, ownership or permission claims.

### Laravel/PHP backend integration

When Next.js/React uses Laravel:

- Treat Laravel as the authoritative backend for its assigned business rules and data.
- Document API routes, authentication method, middleware, validation rules and response formats.
- Keep API base URLs environment-configured.
- Validate and authorize requests in Laravel, not only in the frontend.
- Use Laravel validation, policies/gates and appropriate CSRF/authentication protections.
- Use consistent error response structures.
- Do not duplicate business logic in the frontend.
- Document CORS, cookies, credentials and token handling.
- Never expose Laravel secrets or privileged credentials in client-side bundles.

### Supabase integration

When Supabase is selected:

- Use the correct client for browser and server contexts.
- Keep service-role keys server-only; never expose them to the browser.
- Enable and verify Row Level Security for tables exposed to client access.
- Write policies based on actual user identity, role and ownership requirements.
- Test policies with authorized and unauthorized users.
- Do not assume that hiding a UI control protects database rows.
- Review storage bucket policies and file access.
- Document migrations, schema and policy changes.
- Prefer version-controlled migrations over undocumented dashboard-only schema edits.

---

## 10. Authentication, authorization and user roles

Authentication and authorization must be designed before protected screens are implemented.

- Identify roles, permissions, ownership rules and access boundaries from the requirements.
- Distinguish authentication (who the user is) from authorization (what the user can do).
- Enforce access on the server/API/database, not only through route guards or hidden UI.
- Protect every sensitive server action and endpoint.
- Handle session expiration, logout, refresh and unauthorized states.
- Use secure cookie/session settings appropriate to the chosen authentication architecture.
- Avoid storing sensitive tokens in localStorage unless a documented architecture and risk assessment specifically justify it.
- Do not invent roles or permission levels.
- Test direct URL access and API calls as unauthorized users.
- Test cross-user and cross-tenant data isolation where applicable.
- Do not create hidden admin access or bypasses.

---

## 11. Security — mandatory from project initialization

Run the installed `security-audit` skill at setup, during implementation, after significant changes and before release.

Review:

- XSS and unsafe HTML rendering
- SQL/NoSQL injection and unsafe query construction
- CSRF and request origin protections
- Authentication and authorization failures
- Broken access control and IDOR
- Server-side request forgery where server-side URL fetching exists
- File upload and download security
- Secret exposure and environment configuration
- Dependency vulnerabilities and supply-chain risks
- CORS configuration
- Rate limiting and abuse controls
- Security headers and HTTPS
- Sensitive data in logs, errors and analytics
- Insecure redirects and URL handling
- Unsafe deserialization or dynamic code execution
- Data leakage through server/client component boundaries
- Next.js caching of user-specific or private data
- Supabase RLS and storage policies where applicable

Security requirements:

- Keep secrets in approved secret storage or local ignored environment files.
- Commit `.env.example` with placeholders only.
- Ensure `.env`, private keys, tokens and credential files are Git-ignored.
- Never place secrets in `NEXT_PUBLIC_*` variables or client bundles.
- Validate and authorize on the server.
- Use parameterized queries or safe ORM/query APIs.
- Escape or sanitize rendered untrusted content according to context.
- Do not use `dangerouslySetInnerHTML` without a justified, sanitized content source and review.
- Do not log passwords, tokens, session cookies or sensitive personal data.
- Use least privilege for service accounts and API tokens.
- Report findings, severity, affected files and remediation. Do not claim a clean audit if it was not run.

---

## 12. Animation and interaction

Use motion only when it improves comprehension, feedback or the intended visual experience.

Potential tools:

- GSAP and ScrollTrigger: https://github.com/greensock/gsap-skills
- Anime.js: https://animejs.com/
- Framer Motion / Motion where appropriate
- Native CSS transitions and animations

Rules:

- Check existing dependencies before adding another animation library.
- Avoid using multiple libraries for the same simple interaction.
- Avoid animation that delays access to content or blocks interaction.
- Avoid layout shifts and horizontal overflow.
- Respect `prefers-reduced-motion`.
- Use transform/opacity-based motion where appropriate.
- Clean up listeners, observers and animation instances.
- Test touch, keyboard and responsive behavior.
- Ensure animations work after route navigation and component remounts.
- Verify no hydration or console errors are introduced.

If Lenis is used, follow the Lenis integration requirements in the HTML-to-WordPress Master Standard and synchronize it correctly with ScrollTrigger.

---

## 13. Accessibility

Build accessible interfaces from the beginning.

- Use semantic HTML and correct landmarks.
- Maintain logical heading hierarchy.
- Provide labels and accessible names.
- Support keyboard navigation and visible focus.
- Ensure dialogs, menus, dropdowns, tabs and popovers have correct keyboard behavior.
- Manage focus when opening and closing overlays.
- Announce important status/error messages appropriately.
- Maintain sufficient contrast.
- Do not rely only on color to communicate state.
- Respect reduced-motion preferences.
- Use accessible table headers and descriptions for data-heavy views.
- Test at minimum with keyboard-only navigation and appropriate automated checks.

Do not add ARIA roles or attributes that conflict with native HTML semantics.

---

## 14. Performance and Core Web Vitals

Target PageSpeed Insights Performance **100 on mobile and desktop**, but measure and report actual results.

- Use optimized images and appropriate responsive sizes.
- Avoid shipping unnecessary JavaScript and dependencies.
- Split code and load heavy features only when needed.
- Optimize font loading and limit unnecessary font weights.
- Avoid layout shifts by reserving media dimensions.
- Keep client components and hydration work limited.
- Avoid repeated renders and expensive computations where they materially affect performance.
- Use appropriate server rendering and caching without leaking private data.
- Optimize API/database calls and avoid waterfalls.
- Monitor bundle size and third-party scripts.
- Test production builds, not only the development server.
- Measure representative routes on mobile and desktop.
- Record actual LCP, INP, CLS and relevant lab metrics.
- If 100 is not reached, report the score, conditions, diagnostics and next steps. Never fabricate a result.

For Next.js, verify the behavior of image optimization, fonts, metadata, caching and rendering for the installed version.

---

## 15. SEO and beta/staging protection

During beta and staging:

- Apply the agreed `noindex, nofollow, noarchive` directives.
- Configure staging robots policy as appropriate.
- Use access control for confidential or private beta content.
- Verify metadata and directives on actual rendered routes.
- Do not assume a single robots.txt rule protects private data.

Before production:

- Review titles, descriptions, canonical URLs and social metadata.
- Review sitemap generation and robots.txt.
- Remove staging-only indexing restrictions when production should be indexed.
- Check redirects, 404s, duplicate routes and structured data.
- Verify that production is not accidentally blocked.
- Do not expose private application routes or data through public indexing.

---

## 16. Testing strategy

Define tests based on the application's risk and functionality.

### Minimum checks

- Lint
- TypeScript/type check
- Production build
- Unit tests for important business logic
- Component tests for complex reusable UI where appropriate
- Integration tests for API/data flows
- End-to-end tests for critical user journeys
- Responsive visual/functional checks
- Accessibility checks
- Security review
- Production-like smoke tests

### Critical user journeys

Test all relevant flows, such as:

- Registration/login/logout/password recovery
- Role-based access
- Create/read/update/delete workflows
- Form validation and submission
- File upload/download
- Search, filtering, sorting and pagination
- Payments or checkout, if included
- Notifications and email, if included
- External integrations
- Error, empty, loading and retry states

### Test data and environments

- Do not use real production personal data in local tests unless explicitly authorized and protected.
- Keep test and production environments separate.
- Use controlled test accounts and fixtures.
- Do not run destructive tests against production.
- Record test results and reproducible failure steps.
- Fix root causes rather than hiding failing tests.

---

## 17. Git, branches and code review

- Inspect Git status and current branch before making changes.
- Do not overwrite uncommitted owner work.
- Use meaningful branch and commit names.
- Keep changes focused and reviewable.
- Inspect diffs before committing.
- Do not commit secrets, generated credentials, local databases, backups or unnecessary build artifacts.
- Do not force-push, rewrite shared history, delete branches or overwrite remote work without explicit approval.
- Run relevant checks before creating a pull request or merging.
- Document migration and environment changes.
- Use the repository's existing workflow unless the owner approves a change.

GitHub PATs and credentials must never be placed in Markdown, Graphify, source code or Git history. Use a secure credential manager or approved secret storage.

---

## 18. Deployment and release

Before deployment:

- Confirm the target environment and deployment platform.
- Verify build output and environment variables.
- Verify API endpoints, database access and authentication configuration.
- Confirm migrations and backups where applicable.
- Check security headers, HTTPS and CORS.
- Confirm staging/production indexing directives.
- Test the production build.
- Run smoke tests for critical user journeys.
- Verify logs and monitoring without exposing secrets.
- Record the release version/commit and rollback method.

Never deploy, run destructive migrations, overwrite production data or change DNS without explicit owner approval.

Document:

- Deployment target and process
- Required environment variable names (not values)
- Build/start commands
- Database migration steps
- Backup and rollback process
- Post-deployment checks
- Known limitations

---

## 19. Project memory and documentation

Maintain project documents as relevant:

```text
docs/
├── PROJECT_STATUS.md
├── REQUIREMENTS.md
├── ARCHITECTURE.md
├── DESIGN_SYSTEM.md
├── DESIGN_DECISIONS.md
├── ROUTES_AND_FEATURES.md
├── DATA_MODEL.md
├── API_CONTRACTS.md
├── AUTH_AND_PERMISSIONS.md
├── SECURITY_REVIEW.md
├── TEST_PLAN.md
├── PERFORMANCE_REPORT.md
├── DEPLOYMENT_AND_ROLLBACK.md
├── ACCESS_AND_ENVIRONMENT.md
└── QA_REPORTS/
```

Create only documents that have meaningful content.

Update Graphify and relevant documents when:

- A feature or route is added, edited or removed
- A component or design system decision changes
- An API, schema, integration or permission model changes
- A bug is discovered or fixed
- A dependency or architecture decision changes
- A deployment or security configuration changes

At session end, record:

- Completed work
- Files/features changed
- Tests actually run and their results
- Decisions made
- Known issues/blockers
- Exact next steps

Do not put credentials, tokens, passwords or private keys in documentation or Graphify. Use secure references only.

---

## 20. Definition of done

A feature or application is not complete merely because the UI renders.

For each feature, verify:

- [ ] Requirement and acceptance criteria are understood.
- [ ] Existing architecture and components were inspected first.
- [ ] Ponytail simplicity review was applied.
- [ ] UI matches the approved design direction.
- [ ] Responsive behavior is verified.
- [ ] Loading, empty, success and error states are handled where applicable.
- [ ] Client and server validation are correct.
- [ ] Authorization is enforced at the server/data boundary.
- [ ] Accessibility basics pass.
- [ ] No unresolved critical console/build/runtime errors remain.
- [ ] Relevant unit/integration/E2E tests pass.
- [ ] Security review has been performed where relevant.
- [ ] Performance impact has been considered.
- [ ] No secrets or sensitive data are exposed.
- [ ] Graphify and project documents are updated.

For application release, also verify production build, environment configuration, deployment smoke tests, monitoring and rollback readiness.

Any failed requirement or accepted exception must be reported honestly and approved by the owner.

---

## 21. First instruction for a new React / Next.js project

Do not start coding immediately.

1. Read this standard and the project root instructions.
2. Review all supplied requirements, references and supporting documents.
3. Inspect the existing repository or confirm that it is a new project.
4. Verify Ponytail, Graphify, Impeccable and security-audit availability.
5. Identify the framework version, stack, backend, database, hosting and integrations.
6. Prepare a requirements inventory and proposed architecture.
7. Identify routes, roles, data entities, API contracts and critical user journeys.
8. Present the proposed design direction and ask for references where needed.
9. Identify security, validation, accessibility and performance requirements.
10. Wait for approval before substantial implementation when architecture or scope decisions are material.

**Core principle:** Vibe Coding accelerates implementation; it does not remove engineering responsibility. Every generated feature must be understandable, secure, tested, maintainable and recoverable by a fresh Claude Code session.
