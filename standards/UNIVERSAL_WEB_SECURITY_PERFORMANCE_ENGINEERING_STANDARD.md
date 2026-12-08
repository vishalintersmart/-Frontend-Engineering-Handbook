# Universal Web Security & Performance Engineering Standard

**Document type:** Reusable engineering standard  
**Applies to:** HTML/CSS/JavaScript, WordPress, React, Next.js, PHP/Laravel, APIs, SaaS applications and web portals  
**Purpose:** Establish security and performance controls from project discovery through production release.

> Security and performance are continuous engineering responsibilities. They must be considered during architecture and implementation, not added as a last-minute checklist.

---

## 1. Scope and governing principles

This standard supplements the project-specific development, UI/UX and QA standards.

Mandatory principles:

- Use secure defaults and least privilege.
- Validate untrusted input on the server.
- Enforce authorization at the server/API boundary.
- Treat browser input, uploaded files, external APIs and stored content as untrusted.
- Protect secrets and personal data.
- Minimize attack surface, dependencies and exposed services.
- Measure performance using real tools and representative conditions.
- Report measured results accurately; never invent scores or test outcomes.
- Do not run destructive or intrusive security tests against systems without authorization.
- Do not change production configuration or data without explicit approval and a recovery plan.

Use current, authoritative security guidance appropriate to the technology and deployment environment. Where relevant, map application risks to OWASP guidance, including the OWASP Top 10 and OWASP API Security Top 10. Do not treat a checklist as a substitute for threat modeling or professional security assessment.

---

## 2. Security ownership and authorization

Before security testing or deployment, establish:

- Which environment is in scope: local, development, staging or production
- Which domains, IPs, APIs and services are authorized
- Whether authenticated testing is permitted
- Which test accounts and roles may be used
- Whether rate, load or fuzz testing is permitted
- Whether third-party services are in scope
- Which actions are prohibited
- Who can approve remediation and deployment

### Safety boundaries

- Test only systems the owner controls or has explicitly authorized.
- Do not perform denial-of-service, destructive payload, data extraction or persistence tests.
- Do not access other users' data to prove an authorization issue.
- Use synthetic accounts and non-sensitive test data.
- Avoid testing payment, email, SMS or external integrations in ways that create real charges or send unwanted messages.
- Stop if testing causes instability or exposes real sensitive data.
- Record the finding safely and notify the owner.

---

## 3. Threat modeling and secure architecture

Perform a lightweight threat model during initial architecture and revisit it when important features change.

### Identify

- Assets: credentials, personal data, business data, files, payment data, source code and administrative functions
- Actors: anonymous visitors, registered users, staff, administrators, service accounts and external systems
- Entry points: pages, forms, APIs, webhooks, uploads, authentication, integrations and administrative tools
- Trust boundaries: browser/server, frontend/backend, application/database, internal/external services
- Sensitive operations: login, password reset, role changes, exports, uploads, payments and destructive actions

### Ask

- What can an attacker control?
- What data or operation could be exposed?
- Can one user access another user's resources?
- Can a lower-privilege user perform an administrative action?
- Can input become executable code, a query or a file path?
- Can an external service send untrusted data into the application?
- What happens if a dependency or integration is unavailable?
- Are logs and error messages revealing sensitive details?

Record significant risks, mitigations, residual risks and owner decisions in `docs/SECURITY_REVIEW.md`.

---

## 4. Input validation and output encoding

### Input validation

- Validate every untrusted value on the server.
- Use allowlists and explicit type, length, range and format constraints.
- Normalize input only where the business rules permit it.
- Reject invalid values with safe, understandable errors.
- Enforce maximum request and field sizes.
- Validate nested objects and arrays, not just top-level fields.
- Validate identifiers and ownership before processing resources.
- Never rely solely on HTML attributes or JavaScript validation.

For forms, follow the project's approved field-validation checklist exactly. Include positive, negative, boundary, whitespace, Unicode and injection test cases where specified.

### Output encoding

- Encode output for its destination context: HTML, attribute, URL, JavaScript, CSS or JSON.
- Use framework templating and escaping mechanisms correctly.
- Do not concatenate untrusted input into executable code or markup.
- Sanitize rich HTML with a maintained allowlist-based sanitizer when rich text is genuinely required.
- Avoid unsafe DOM sinks such as `innerHTML` for untrusted content.
- Do not assume that input validation alone prevents XSS.

### SQL and query safety

- Use parameterized queries or the framework's safe query builder.
- Do not concatenate untrusted input into SQL.
- Use least-privilege database accounts.
- Validate sort columns, table names and other query structure against explicit allowlists; these often cannot be safely parameterized as ordinary values.

---

## 5. Authentication and session security

- Use established, maintained authentication libraries or framework mechanisms.
- Never store plaintext passwords.
- Use an appropriate password hashing algorithm and secure configuration.
- Enforce password reset tokens with expiry, single use and secure randomness.
- Avoid revealing whether an account exists during login or recovery unless the product explicitly requires it and the risk is accepted.
- Rate-limit login, registration, password reset and verification flows.
- Support secure session invalidation on logout and sensitive account changes.
- Rotate session identifiers after authentication and privilege changes where applicable.
- Use secure cookie attributes: `HttpOnly`, `Secure` and an appropriate `SameSite` policy.
- Set sensible session expiry and inactivity behavior.
- Protect against session fixation and token leakage.
- Do not put session tokens or sensitive credentials in URLs.
- Use multi-factor authentication for privileged accounts where supported and appropriate.
- Keep authentication errors and logs free of secrets.

Do not create custom cryptography or roll your own authentication protocol.

---

## 6. Authorization and access control

Authentication answers who the user is. Authorization determines what that user can do.

- Deny by default.
- Enforce permissions on the server/API for every protected action.
- Check resource ownership and tenant boundaries on every relevant request.
- Do not trust role names, user IDs, prices or permission flags supplied by the browser.
- Do not rely on hidden buttons or frontend route guards as security controls.
- Prevent insecure direct object reference (IDOR/BOLA) vulnerabilities.
- Verify permissions for list, detail, update, delete, export and bulk operations.
- Apply the same authorization rules to APIs, background jobs and alternate entry points.
- Test both allowed and denied behavior for every important role.
- Record sensitive administrative actions where auditability is required.

Use the existing approved role model. Do not invent new roles or bypass established approval flows without owner approval.

---

## 7. CSRF, CORS and browser security

### CSRF

- Protect cookie-authenticated state-changing requests against CSRF.
- Use framework-supported CSRF protections and tokens.
- Validate request origin where appropriate as a defense in depth.
- Do not use GET requests for state-changing operations.
- Configure `SameSite` cookies appropriately, but do not assume they replace all CSRF controls.

### CORS

- Allow only required origins.
- Avoid wildcard origins when credentials are enabled.
- Restrict methods and headers to those required.
- Do not reflect arbitrary `Origin` values.
- Treat CORS as a browser access policy, not as authentication or authorization.

### Browser protections

- Use a Content Security Policy appropriate to the application.
- Avoid unsafe inline script allowances where practical.
- Use Subresource Integrity for suitable externally hosted static assets.
- Prevent clickjacking using CSP `frame-ancestors` and/or compatible frame protections.
- Set `X-Content-Type-Options: nosniff`.
- Set a deliberate `Referrer-Policy`.
- Set a suitable `Permissions-Policy`.
- Use HTTPS throughout and eliminate mixed content.

---

## 8. Security headers and HTTPS verification

Review headers based on application behavior and hosting compatibility.

| Header/control | Purpose |
|---|---|
| Strict-Transport-Security | Enforces HTTPS after a valid HTTPS deployment |
| Content-Security-Policy | Restricts permitted content sources and framing |
| X-Content-Type-Options: nosniff | Prevents MIME-type sniffing |
| Referrer-Policy | Controls referrer information |
| Permissions-Policy | Restricts selected browser capabilities |
| CSP frame-ancestors | Controls which sites may embed the page |

Important:

- Configure headers at the correct server, proxy, CDN or application layer.
- Verify the actual HTTP response headers using browser network tools or command-line HTTP inspection.
- A `<meta>` tag is not a substitute for every response header.
- Do not blindly copy a strict CSP that breaks required scripts, fonts, analytics or payment integrations.
- Test CSP in report-only mode where appropriate before enforcement.
- Enable HSTS only when HTTPS is correctly deployed across the intended host scope. Understand `includeSubDomains` and preload implications before using them.
- Keep TLS certificates valid and renewals monitored.
- Redirect HTTP to HTTPS without redirect loops.
- Do not claim a header is configured until the response has been inspected.

---

## 9. File upload security

Treat every uploaded file as hostile.

- Authenticate and authorize upload actions.
- Enforce file size and request size limits.
- Allowlist required file extensions.
- Verify actual file type/content; do not trust the supplied MIME type or filename.
- Generate server-side filenames.
- Prevent path traversal and overwrite attacks.
- Store uploads outside executable web roots where possible.
- Disable script execution in upload directories.
- Scan files with an approved malware-scanning process where available and appropriate.
- Apply image/document processing limits to prevent resource exhaustion.
- Restrict archive extraction and protect against archive path traversal and decompression bombs.
- Serve downloads with safe content disposition and content type.
- Require authorization for private file retrieval.
- Avoid exposing internal storage paths.
- Test invalid, oversized, mismatched and malicious file cases safely.

---

## 10. API and integration security

- Require authentication for private endpoints.
- Enforce authorization per resource and operation.
- Validate request schemas and types.
- Apply request body and response size limits.
- Rate-limit sensitive and expensive endpoints.
- Use pagination and bounded query parameters.
- Avoid exposing stack traces, internal IDs or unnecessary fields.
- Validate webhook signatures and timestamps where supported.
- Prevent replay where the integration protocol allows it.
- Store API credentials securely and rotate them.
- Use scoped tokens with minimum permissions.
- Set timeouts and safe retry policies.
- Avoid logging authorization headers, tokens or sensitive payloads.
- Handle upstream errors without exposing internal details.
- Do not trust data returned by third-party services without validation.

For APIs, assess risks such as broken object-level authorization, broken authentication, unrestricted resource consumption, excessive data exposure, unsafe consumption of third-party APIs and security misconfiguration.

---

## 11. Database and data protection

- Use least-privilege database users.
- Separate development, staging and production credentials.
- Use parameterized queries.
- Restrict database network access.
- Encrypt traffic to databases where supported.
- Protect sensitive data at rest according to its classification and hosting capabilities.
- Avoid storing data that the product does not need.
- Define retention and deletion behavior.
- Protect exports and backups.
- Restrict access to production data.
- Use anonymized or synthetic data for development and QA.
- Avoid copying production personal data into staging.
- Verify migrations and rollback plans before execution.
- Never run destructive database commands without explicit approval and a verified backup/recovery plan.

---

## 12. Secrets and configuration management

Never place raw credentials in:

- Source code
- Git history
- `CLAUDE.md`
- Graphify nodes or exports
- Markdown documentation
- Screenshots or QA reports
- Public issue trackers
- Browser-delivered JavaScript
- Client-side environment variables

Use:

- A password manager or approved secret manager
- Environment variables or protected deployment secrets
- Local `.env` files excluded from Git
- `.env.example` containing placeholder values only
- Short-lived and least-privilege credentials
- Separate credentials per environment

If a secret is committed or exposed:

1. Treat it as compromised.
2. Revoke or rotate it.
3. Review access logs where available.
4. Remove it from active code and configuration.
5. Address Git history exposure appropriately.
6. Record the incident without copying the secret into the report.

A frontend environment variable is not secret merely because it is named with a private-looking prefix. Anything bundled into browser code must be considered public.

---

## 13. WordPress-specific security

- Keep WordPress core, themes and plugins maintained.
- Remove unused themes and plugins when safe and approved.
- Use reputable sources and verify plugin provenance.
- Avoid nulled or pirated themes/plugins.
- Use least-privilege WordPress roles.
- Protect administrator accounts with strong authentication and MFA where available.
- Keep file editing and debug display disabled in production unless a controlled operational requirement exists.
- Use WordPress nonces for relevant state-changing actions, alongside capability checks.
- Sanitize input, validate data and escape output using the appropriate WordPress APIs.
- Use `$wpdb->prepare()` for dynamic SQL.
- Verify capabilities before privileged actions.
- Protect AJAX, REST and admin-post handlers with authentication, authorization and request validation.
- Restrict XML-RPC only when compatible with the project's integrations and requirements.
- Keep backups and test restoration.
- Protect `wp-config.php`, backups, logs and environment files.
- Prevent public access to sensitive backup, log, configuration and source files.
- Review file permissions and upload execution rules.
- Avoid direct edits to WordPress core or vendor plugin files.
- Test plugin/theme updates in staging before production.

Do not assume a security plugin alone makes a WordPress site secure.

---

## 14. React and Next.js-specific security

- Keep server-only secrets on the server.
- Never expose private keys through public environment variable prefixes or client bundles.
- Validate and authorize Server Actions and API routes independently.
- Treat Server Actions as public request entry points.
- Validate route parameters, search parameters, headers, cookies and request bodies.
- Use safe rendering and avoid unsafe HTML injection.
- Review middleware and route protection; do not treat middleware as the only authorization layer.
- Protect server-side data fetching from SSRF and unsafe URL input.
- Avoid leaking server errors, environment values or internal data through serialized props.
- Set appropriate caching rules for authenticated and personalized content.
- Review image, redirect and remote-resource configuration.
- Keep dependencies current and review supply-chain risk.
- Test production builds, not only development mode.

---

## 15. PHP and Laravel-specific security

- Use framework-supported validation, authentication, authorization and CSRF protection.
- Apply policies/gates or equivalent authorization checks.
- Use mass-assignment protection and explicit validated fields.
- Avoid unsafe deserialization and dynamic code execution.
- Use parameter binding for database access.
- Keep debug mode disabled in production.
- Keep application keys and credentials outside version control.
- Restrict writable directories and protect storage/log exposure.
- Validate file uploads and downloads.
- Configure trusted proxies and hosts correctly.
- Review CORS, session, cookie and rate-limit settings.
- Use safe queue/job serialization and authorization assumptions.
- Do not expose exception traces or environment configuration to visitors.

---

## 16. Dependency and supply-chain security

- Use maintained dependencies from trusted registries.
- Review package provenance and maintenance status.
- Avoid unnecessary dependencies.
- Commit and respect lockfiles.
- Run the ecosystem's supported dependency audit.
- Review critical and high-severity advisories.
- Update vulnerable packages with compatibility tests.
- Remove abandoned or unused packages where safe.
- Pin or constrain versions deliberately.
- Review install scripts and packages with elevated lifecycle behavior.
- Do not paste unknown install commands into production environments without inspection.
- Rebuild and test after dependency changes.

A vulnerability scanner's result is evidence for review, not proof that the application is secure or insecure by itself.

---

## 17. Logging, monitoring and error handling

- Log security-relevant events without recording secrets.
- Record authentication failures, permission denials and important administrative actions where appropriate.
- Protect logs from public access and unauthorized modification.
- Avoid logging passwords, tokens, session cookies, payment data or unnecessary personal information.
- Return safe, user-friendly errors.
- Keep stack traces and debug details out of production responses.
- Monitor availability, error rates and unusual resource use.
- Define alerting and incident ownership for production systems.
- Set retention and access rules for logs.
- Ensure error reporting does not expose sensitive request data.

---

## 18. Security testing workflow

Perform security checks throughout development, not only at release.

### During implementation

- Review trust boundaries and data flows.
- Validate inputs and encode outputs.
- Review authentication and authorization.
- Check secrets and environment handling.
- Review dependencies.
- Test negative and boundary cases.
- Inspect error handling and logs.

### Before release

- Run dependency and static analysis checks available for the stack.
- Review security headers and HTTPS responses.
- Test authentication and role permissions.
- Test IDOR/BOLA protections with authorized test accounts.
- Test CSRF protections where applicable.
- Test XSS and injection handling using safe, non-destructive test cases.
- Test upload restrictions.
- Review CORS and caching behavior.
- Inspect exposed files, debug endpoints and source maps as appropriate.
- Verify staging and production configuration.
- Review backup and recovery readiness.

### Finding severity

Use the organization's approved severity scheme. If none exists, classify findings by practical impact, exploitability, exposure and affected data/action. Clearly separate:

- Confirmed vulnerability
- Suspected issue requiring validation
- Configuration concern
- Hardening recommendation
- Informational observation

Do not report a theoretical concern as a confirmed exploit.

---

## 19. Performance engineering principles

Performance must be designed into the architecture.

- Ship only the code and assets required for the current page.
- Minimize JavaScript and third-party scripts.
- Optimize images and video.
- Avoid layout shifts.
- Use efficient fonts and loading strategies.
- Reduce render-blocking resources.
- Cache static assets appropriately.
- Use CDN delivery where appropriate.
- Avoid excessive DOM size and expensive rendering.
- Optimize database queries and API response sizes.
- Avoid waterfalls of sequential network requests.
- Measure real bottlenecks before optimizing.
- Re-test after major visual, animation, dependency or content changes.

Do not optimize blindly or remove required functionality to improve a score.

---

## 20. Core Web Vitals and performance targets

Use these current “good” field thresholds at the 75th percentile as the target reference:

| Metric | Good target |
|---|---:|
| Largest Contentful Paint (LCP) | ≤ 2.5 seconds |
| Interaction to Next Paint (INP) | ≤ 200 milliseconds |
| Cumulative Layout Shift (CLS) | ≤ 0.1 |

Also inspect diagnostic metrics such as:

- First Contentful Paint (FCP)
- Time to First Byte (TTFB)
- Total Blocking Time (TBT) in lab testing
- Speed Index
- Resource loading and transfer sizes

### Project targets

- Aim for Google PageSpeed Insights score 100 on mobile and desktop where technically achievable.
- Aim for page load under 3 seconds under a clearly stated test condition.
- Treat these as project goals, not guaranteed outcomes.
- Record the tested URL, date, device mode, test environment and measured scores.
- Distinguish lab results from field data.
- Do not claim a Core Web Vital passes based only on a Lighthouse score.
- A score of 100 does not prove security, accessibility or a good user experience.

---

## 21. Frontend performance

### Images

- Use appropriately sized images.
- Prefer modern formats such as AVIF or WebP where supported by the delivery pipeline.
- Compress without visibly damaging quality.
- Define width and height or aspect ratio to reduce layout shift.
- Lazy-load below-the-fold images.
- Do not lazy-load the primary above-the-fold/LCP image by default.
- Use responsive image sources where useful.
- Avoid shipping oversized desktop images to small screens unnecessarily.

### Fonts

- Load only required families and weights.
- Prefer optimized WOFF2 assets where appropriate.
- Use `font-display` deliberately.
- Preload only critical fonts.
- Avoid excessive font variants.
- Ensure fallback fonts do not create major layout shifts.

### JavaScript and CSS

- Remove unused code and dependencies.
- Split code where it improves initial loading.
- Defer or asynchronously load non-critical scripts where safe.
- Minify and compress production assets.
- Avoid expensive main-thread work.
- Use passive listeners where appropriate.
- Avoid repeated DOM reads/writes that cause layout thrashing.
- Reduce unused CSS and duplicate rules.
- Avoid loading animation libraries on pages that do not need them.

### Third-party scripts

- Review analytics, chat, tracking, maps, embeds and marketing scripts.
- Load only approved integrations.
- Defer non-critical scripts.
- Measure their effect on performance and privacy.
- Remove unused integrations.
- Ensure consent requirements are respected where applicable.

---

## 22. Backend, API and database performance

- Measure slow endpoints and queries.
- Add indexes based on actual query patterns.
- Avoid N+1 query behavior.
- Paginate large result sets.
- Limit response payloads to required fields.
- Cache data only where correctness and privacy allow.
- Set cache keys and invalidation rules carefully.
- Use timeouts and bounded retries for external services.
- Avoid unbounded background jobs and loops.
- Monitor queue depth and job failures.
- Avoid leaking one user's cached data to another user.
- Do not cache personalized responses publicly.
- Load-test only with authorization and an agreed safe test profile.

---

## 23. Animation and rendering performance

- Prefer transform and opacity animation where appropriate.
- Avoid repeatedly animating layout-affecting properties.
- Keep the number of simultaneous animated elements reasonable.
- Avoid unnecessary blur, backdrop-filter and large-area effects.
- Use `will-change` sparingly and only when justified.
- Avoid scroll handlers that perform expensive synchronous work.
- Coordinate Lenis and GSAP ScrollTrigger correctly when both are used.
- Clean up observers, listeners and animation instances.
- Test on lower-powered mobile devices.
- Respect reduced-motion preferences.
- Verify animation does not delay content access or interaction.

---

## 24. Caching, CDN and compression

- Enable appropriate HTTP compression such as Brotli or gzip.
- Use cache-control policies based on content type and sensitivity.
- Version or fingerprint static assets for cache invalidation.
- Use long-lived immutable caching only for versioned assets.
- Avoid caching authenticated or personalized content publicly.
- Configure CDN cache rules carefully.
- Purge or invalidate cache after deployments where needed.
- Verify the actual response headers and behavior.
- Ensure cached HTML does not retain stale security or SEO directives.

---

## 25. Environment and deployment hardening

### Development

- Use test data and non-production credentials.
- Keep debug tools and verbose errors limited to local development.
- Do not expose development servers publicly without protection.

### Staging / beta

- Protect private previews with authentication where appropriate.
- Set `noindex,nofollow` and appropriate staging robots controls.
- Check canonical URLs and sitemap behavior.
- Prevent staging from sending real emails, payments or customer notifications unless explicitly approved.
- Use separate credentials and data.
- Do not assume robots directives provide access control.

### Production

- Enforce HTTPS.
- Disable debug mode and public error details.
- Confirm production environment variables and secrets.
- Verify security headers.
- Verify authentication, authorization and rate limits.
- Check backup and rollback readiness.
- Check logs and monitoring.
- Confirm production indexing, canonical and sitemap settings.
- Remove staging-only restrictions only after production configuration is verified.
- Confirm no staging hostnames, test credentials or debug endpoints remain exposed.

---

## 26. Backup, rollback and incident readiness

Before a risky deployment or migration:

- Identify what can fail.
- Confirm a recent backup exists.
- Verify that restoration is possible.
- Record the rollback procedure.
- Identify who can approve rollback.
- Avoid destructive schema changes without a migration plan.
- Use staged or reversible changes where possible.
- Keep a record of deployment version and relevant commit.
- After deployment, verify critical user journeys and monitoring.

A backup is not proven until restoration has been tested or otherwise validated according to the project's operational requirements.

---

## 27. Required evidence and reporting

Every security/performance report must state:

- Target URL/environment or repository/commit
- Date and test conditions
- Tools and versions where relevant
- Checks actually performed
- Findings and severity
- Evidence (redacted screenshots, response headers, logs or test output)
- Impact and affected component
- Recommended remediation
- Retest result
- Limitations and untested areas

Never:

- Invent a PageSpeed score.
- Claim headers exist without inspecting responses.
- Claim a penetration test was performed when only a scanner ran.
- Claim an issue is fixed without retesting.
- Include raw secrets or personal data in evidence.
- Present a clean automated scan as a guarantee of security.

---

## 28. Release gates

A release must not proceed until applicable critical gates are satisfied or an authorized owner explicitly accepts the documented risk.

### Security gate

- [ ] No known unresolved critical security issue.
- [ ] Authentication and authorization verified.
- [ ] Sensitive endpoints enforce server-side permissions.
- [ ] Input validation and output encoding reviewed.
- [ ] Upload handling reviewed where applicable.
- [ ] Secrets are not committed or exposed.
- [ ] HTTPS and required security headers verified.
- [ ] Production debug exposure disabled.
- [ ] Dependencies reviewed for relevant known vulnerabilities.
- [ ] Staging and production configuration checked.
- [ ] Backup and rollback plan confirmed for risky changes.

### Performance gate

- [ ] PageSpeed/Lighthouse results captured where applicable.
- [ ] Mobile and desktop checked.
- [ ] Core Web Vitals reviewed using appropriate data.
- [ ] Images and fonts optimized.
- [ ] JavaScript and third-party scripts reviewed.
- [ ] No major layout shifts or blocking interactions.
- [ ] Important API/database bottlenecks reviewed.
- [ ] Actual measured results documented.

### Operational gate

- [ ] Production configuration verified.
- [ ] Logs and monitoring available.
- [ ] Backup/recovery readiness confirmed.
- [ ] Deployment and rollback steps documented.
- [ ] Critical user journeys smoke-tested.

---

## 29. Claude Code execution instructions

When working on security or performance:

1. Read the project `CLAUDE.md`, relevant development standards and current project status.
2. Query Graphify for affected routes, components, APIs, data models and dependencies.
3. Inspect the actual implementation and environment configuration.
4. Verify relevant installed skills/tools before using them.
5. Define authorized scope and safe test boundaries.
6. Identify risks before making changes.
7. Make focused, minimal changes that preserve approved behavior.
8. Run relevant tests and inspect actual outputs.
9. Verify fixes in the affected environment.
10. Update security/performance reports, project status and Graphify after verifying the actual changes.

### Required discipline

- Do not perform intrusive testing without authorization.
- Do not run production load tests or destructive scans without explicit approval.
- Do not change hosting, DNS, firewall, database or production settings without approval.
- Do not expose or store credentials.
- Do not silently weaken validation, authentication, authorization or security headers to make a test pass.
- Do not optimize by removing necessary functionality.
- If the environment prevents verification, report the limitation instead of assuming success.

---

## 30. Definition of done

Security and performance work is complete only when:

- Scope and authorization are clear.
- Relevant risks have been assessed.
- Changes follow secure implementation practices.
- Applicable tests have been executed.
- Results and limitations are documented.
- Fixes have been retested.
- Performance claims are backed by measured evidence.
- No secrets are exposed.
- Deployment and rollback implications are understood.
- Project status and Graphify reflect the verified state.

**Core principle:** Secure by design, fast by measurement, and honest about evidence.
