# Universal QA & Security Standard — Websites and Applications

**Document type:** Reusable Claude Code project instruction  
**Applies to:** HTML websites, HTML-to-WordPress projects, WordPress sites, React applications, Next.js applications and connected backends  
**Related standards:**  
- `CLAUDE_MASTER_STANDARD_HTML_TO_WORDPRESS.md`
- `WORDPRESS_DEVELOPMENT_STANDARD.md`
- `REACT_NEXTJS_APPLICATION_DEVELOPMENT_STANDARD.md`

**Status:** Mandatory baseline. Use the relevant technology-specific checks for each project. Do not silently weaken an approved requirement.

---

## 1. Purpose and QA principles

QA is continuous engineering work, not a final activity performed only before launch.

The purpose of this standard is to ensure that every delivered project is:

- Functionally correct against approved requirements
- Visually consistent with the approved design
- Responsive across supported screen sizes and zoom levels
- Accessible to the agreed project standard
- Secure against relevant threats
- Reliable across critical user journeys
- Performant under representative conditions
- Maintainable and ready for handover

### Non-negotiable principles

1. Test against documented requirements and acceptance criteria.
2. Inspect the implementation and understand the feature before testing it.
3. Test positive, negative, boundary, permission and failure scenarios.
4. Verify server-side behavior; a working UI alone is not proof of correctness.
5. Record actual results and evidence.
6. Do not fabricate test execution, screenshots, reports, PageSpeed scores or security results.
7. Do not mark a release gate as passed while a critical failure remains.
8. Document approved exceptions, residual risks and untested areas.
9. Never run destructive or intrusive tests against production without explicit authorization and a safe test plan.
10. Update Graphify and project status after meaningful defects, fixes, decisions and QA results.

---

## 2. QA planning before implementation

At project start, prepare a QA plan based on the requirements and technology stack.

Identify:

- Application type and architecture
- Pages, routes and templates
- User roles and permissions
- Critical user journeys
- Forms and field rules
- APIs and external integrations
- Data entities and important business rules
- File uploads/downloads
- Payment or other high-risk workflows, if present
- Browser/device support
- Accessibility expectations
- Security and privacy risks
- Performance targets
- Beta/staging and production environments
- Deployment and rollback constraints

Create or maintain:

```text
docs/
├── TEST_PLAN.md
├── REQUIREMENTS_TRACEABILITY.md
├── TEST_CASES/
├── BUG_REPORTS/
├── SECURITY_REVIEW.md
├── PERFORMANCE_REPORT.md
├── ACCESSIBILITY_REPORT.md
├── RELEASE_CHECKLIST.md
└── QA_REPORTS/
```

Create only the documents needed by the project. Keep them concise, current and evidence-based.

### Requirements traceability

For each important requirement, record:

- Requirement ID and description
- Priority/risk
- Page, component, API or workflow affected
- Acceptance criteria
- Related test cases
- Test status
- Defect references
- Evidence or report reference

Every critical requirement must have at least one corresponding test. High-risk requirements need negative and boundary tests as well as the expected success case.

---

## 3. Test levels and test types

Select test levels according to project size and risk.

### Static checks

- Linting and formatting
- Type checking
- HTML validation
- CSS/Sass checks
- PHP/static analysis where appropriate
- Dependency and secret scanning
- Configuration review
- Build checks

### Unit tests

Test isolated business logic and utilities, such as:

- Validation and formatting functions
- Calculations and pricing rules
- Permission helpers
- Data transformation
- Date/time and boundary logic
- State transitions

### Component tests

Test complex reusable components and their states:

- Inputs and forms
- Navigation and menus
- Dialogs and popovers
- Tabs and accordions
- Data tables and filters
- Loading, empty, success and error states

### Integration tests

Test boundaries between systems:

- Frontend and backend
- API and database
- Authentication and authorization
- Form submission and email
- File upload and storage
- Third-party integrations
- WordPress hooks/plugins/custom fields
- Supabase policies and storage, where used

### End-to-end tests

Test critical user journeys through the application as a user would experience them.

Do not rely exclusively on E2E tests; use unit and integration tests for more focused diagnosis.

### Manual exploratory testing

Explore realistic use, unexpected input, navigation, interruption, slow network, browser differences and usability issues that automated tests may not reveal.

---

## 4. Functional testing checklist

For every page, route or template, verify applicable items:

- Page loads at the correct URL.
- Correct content and section order appear.
- Navigation, logo and breadcrumbs work.
- Internal and external links lead to intended destinations.
- Buttons perform their advertised actions.
- Forms accept valid data and reject invalid data.
- Loading, success, empty and error states are correct.
- Search, sorting, filtering and pagination work where present.
- Dynamic data is current and correctly associated with the user.
- Refresh and direct URL access behave correctly.
- Browser back/forward navigation works.
- Session expiration and re-authentication behave correctly.
- Duplicate submissions are prevented where necessary.
- Network failures are handled clearly.
- No content or functionality disappears at supported sizes.
- No unintended behavior is introduced by caching or optimization.

### Feature acceptance

A feature is not complete merely because its main success path works. Verify:

- Normal case
- Invalid input
- Empty input
- Boundary values
- Unauthorized access
- Missing or stale data
- Network/server failure
- Duplicate action
- Refresh/retry behavior
- Mobile and keyboard behavior where relevant

---

## 5. Field validation and form testing

The owner-provided **Field Validation Checklist** is a mandatory reference for applicable fields. Preserve the original test cases and expected results in:

`docs/reference/FIELD_VALIDATION_CHECKLIST.md`

It covers Name, Phone, Email, Message and Subject, including whitespace, length, Unicode, punctuation, injection attempts and valid/invalid formats.

### Required form checks

- Required and optional fields
- Empty values
- Whitespace-only values
- Leading/trailing whitespace
- Tabs and newline characters
- Minimum and maximum lengths
- Valid and invalid formats
- Unicode and legitimate punctuation
- Malformed and unexpected input
- Script/HTML injection attempts
- SQL injection attempts
- Template injection attempts where relevant
- Duplicate submissions
- Submit/loading state
- Success and failure messages
- Backend/API validation
- Authorization and CSRF protections
- Spam/rate-limit behavior where required
- Keyboard and mobile usability
- Reset behavior and preservation after recoverable errors

### Validation security

- Client-side validation improves usability; it is not a security boundary.
- Repeat validation on the server.
- Use allowlists and type/length/range checks appropriate to the field.
- Encode output according to its context.
- Use parameterized database queries or safe ORM APIs.
- Never concatenate untrusted input into SQL or executable code.
- Do not rely on a regex alone to prevent XSS or SQL injection.
- Do not reject legitimate Unicode or punctuation unless the actual business rule requires it.
- Confirm field rules with the owner if the project-specific requirement differs from the supplied checklist.

Create a test matrix mapping every applicable source test case to the form and implementation. Record actual Pass/Fail results.

---

## 6. Authentication and authorization testing

Authentication and authorization are separate concerns and must be tested separately.

### Authentication

Where applicable, test:

- Valid login
- Invalid username/email
- Invalid password
- Empty credentials
- Account not found
- Disabled, locked or unverified account
- Password reset/recovery
- Session creation
- Session expiration
- Logout and session invalidation
- Refresh/token expiry
- Concurrent sessions according to requirements
- Rate limiting and brute-force protections
- MFA/OTP flows if present
- Error messages that do not unnecessarily disclose account existence

### Authorization

For every protected page, action and API endpoint:

- Authorized role can perform the permitted action.
- Unauthorized role is denied.
- Unauthenticated user is denied where required.
- Direct URL access is checked.
- Direct API calls are checked.
- Object ownership is checked.
- Cross-user data access is denied.
- Cross-team/tenant data isolation is verified where relevant.
- Privileged operations require server-side capability checks.
- Hiding a button does not count as authorization.
- Changing a client-side role, ID or request payload does not grant access.

Use a role/permission matrix derived from the approved requirements. Never invent additional roles or silently change access rules.

---

## 7. API and backend testing

For every API or backend operation, verify:

- Correct method and route
- Authentication requirements
- Authorization and ownership checks
- Request schema validation
- Required and optional fields
- Boundary and malformed values
- Correct success status and response schema
- Correct validation/error status
- Safe error messages
- Database persistence and consistency
- Duplicate/idempotency behavior where required
- Pagination, sorting and filtering where applicable
- Rate limits and abuse protections
- Timeouts and upstream failures
- Retry behavior
- Logging without secret or sensitive-data leakage
- CORS and origin behavior where relevant

### Data integrity

- Verify create/read/update/delete behavior.
- Verify relationships and foreign-key constraints.
- Check transaction boundaries for multi-step operations.
- Verify rollback on failure where applicable.
- Check duplicate and race-condition scenarios for important operations.
- Ensure users cannot change protected fields by manipulating requests.
- Verify that deleted/archived records follow the agreed retention behavior.
- Do not use real production data in test environments unless explicitly approved and protected.

---

## 8. File upload and download testing

Where file handling exists, test:

- Allowed file types
- Disallowed file types
- Extension/MIME/content mismatch
- Empty file
- Maximum permitted size
- File exceeding the limit
- Unexpected filename and special characters
- Duplicate filenames
- Very long filenames
- Malformed or corrupted files
- Unauthorized upload
- Unauthorized download
- Path traversal attempts
- Executable or active content
- Storage permissions and public/private access
- Safe download headers and filenames
- Malware scanning where required by the risk and environment
- Cleanup and retention behavior

Never trust the browser-provided file extension, MIME type or filename. Validate on the server and store files safely.

---

## 9. Responsive, visual and browser QA

For projects using the HTML Master Checklist, preserve and execute its full responsive and visual requirements. Do not replace them with this shorter summary.

### Minimum viewport categories

- Large desktop
- Desktop
- Small laptop
- Tablet landscape
- Tablet portrait
- Large mobile
- Small mobile
- Intermediate widths around actual breakpoints

### Browser zoom

For the HTML project checklist, test:

- 75%
- 80%
- 90%
- 100%
- 110%
- 125%
- 150%

### Visual checks

- Correct page and section order
- Typography, font weights and line heights
- Colors and contrast
- Spacing and alignment
- Images and aspect ratios
- Buttons, cards and forms
- Borders, shadows and radii
- Hover, active, focus and disabled states
- Responsive navigation
- Footer layout
- Empty, loading and error states
- Animation timing and behavior
- No text clipping or overlapping
- No abnormal section gaps
- No unintended horizontal overflow

Compare with approved references/screenshots. Do not mark visual QA passed merely because the page looks generally attractive.

### Browser compatibility

Test supported browsers according to project requirements, normally including current Chrome and Edge, plus Firefox and Safari where applicable.

Check layout, fonts, forms, navigation, JavaScript, animations and media.

---

## 10. Accessibility testing

Perform accessibility checks throughout development, not only at release.

Verify:

- Semantic HTML and landmarks
- Correct heading hierarchy
- Accessible names for controls
- Labels and descriptions for inputs
- Keyboard-only operation
- Visible and logical focus order
- Focus management for dialogs and menus
- Correct accessible state for toggles, tabs and accordions
- Appropriate error and status announcements
- Sufficient text and non-text contrast
- Meaningful image alt text and empty alt for decorative images
- Accessible link and button names
- No interaction dependent only on color
- Reduced-motion preferences
- Zoom and text resizing
- Accessible tables and data visualizations

Use automated accessibility scanners as aids, not as proof of complete accessibility. Manually test critical interactions with keyboard and assistive technology where practical.

---

## 11. Security testing and security-audit workflow

Use the installed `security-audit` skill from project initialization and repeat after significant changes and before release.

### Scope

Review relevant risks, including:

- XSS (stored, reflected and DOM-based)
- SQL/NoSQL injection
- Command injection
- Template injection
- CSRF
- Broken access control and IDOR
- Authentication/session weaknesses
- Privilege escalation
- SSRF where server-side URL fetching exists
- Insecure file uploads/downloads
- Path traversal
- Open redirects
- CORS misconfiguration
- Sensitive data exposure
- Secrets in code, Git, logs or client bundles
- Vulnerable or untrusted dependencies
- Insecure deserialization/dynamic code execution
- Missing rate limits or abuse protections
- Debug/error information leakage
- Unsafe security headers and TLS configuration
- Misconfigured storage/database policies
- Cache leakage of private or user-specific data

### Security review procedure

1. Identify the application, environment and authorized scope.
2. Review architecture, data flows, trust boundaries and roles.
3. Inspect code, configuration, dependencies and exposed endpoints.
4. Run safe static and dependency checks.
5. Test relevant controls using non-destructive test cases.
6. Verify server-side enforcement.
7. Record each finding with severity, evidence, affected component and remediation.
8. Retest fixes.
9. Record residual risks and owner-approved exceptions.

### Safety constraints

- Do not run destructive scans or exploit attempts against production without explicit authorization and a written test plan.
- Do not access data belonging to other users.
- Do not attempt credential theft, persistence or destructive payloads.
- Use test accounts and non-sensitive data.
- Keep security test evidence free of passwords, tokens and personal secrets.
- Stop and report if testing reveals unintended access to real sensitive data.

### Security headers

Where applicable, verify actual HTTP response headers, including:

- Content-Security-Policy
- Strict-Transport-Security
- X-Content-Type-Options: nosniff
- X-Frame-Options or CSP `frame-ancestors`
- Referrer-Policy
- Permissions-Policy

Do not blindly deploy a restrictive CSP or HSTS policy. Check dependencies, subdomains, embeds and deployment architecture first. Headers must be set at the appropriate server/CDN layer when required, not merely represented in HTML.

---

## 12. Performance and PageSpeed QA

### Performance target

Target Google PageSpeed Insights Performance **100 for both mobile and desktop**. This is a target that must be measured; it is not a guarantee.

For every agreed representative page:

- Run mobile and desktop tests.
- Record the URL, environment, date and actual scores.
- Save or link the report where possible.
- Review the diagnostics and opportunities.
- Implement appropriate optimizations.
- Re-test after changes.

### Core Web Vitals

Aim for Google's good thresholds at the 75th percentile where field data is available:

- LCP: 2.5 seconds or less
- INP: 200 milliseconds or less
- CLS: 0.1 or less

Also review FCP, TTFB, TBT and Speed Index where available.

### Performance diagnostics

Check:

- Server response time
- Render-blocking CSS and JavaScript
- Image dimensions, formats and compression
- LCP image priority and loading behavior
- Font loading and layout shifts
- JavaScript execution and bundle size
- Unused CSS/JavaScript
- Third-party scripts
- Caching, compression and CDN behavior
- Database/API response time
- Excessive DOM complexity
- Animation workload
- Network requests and failed resources

Do not lazy-load the actual above-the-fold LCP image unnecessarily. Lazy-load below-the-fold media where appropriate.

### Reporting

If the score is below target, report:

- Actual mobile and desktop scores
- Test conditions
- Main causes
- Optimizations attempted
- Remaining blockers
- Next recommended action

Never invent scores or claim that indexing protection is the reason for a lower Performance score. SEO and Performance are separate Lighthouse categories.

---

## 13. Beta, staging and production checks

### Beta/staging

- Verify `noindex, nofollow, noarchive` where required.
- Verify robots.txt behavior where applicable.
- Use authentication/access controls for confidential beta content.
- Check rendered pages and HTTP responses.
- Ensure test accounts and data are not exposed.
- Do not treat robots.txt as a security mechanism.

### Production release

- Review and deliberately update robots meta and robots.txt.
- Verify canonical URLs and sitemap.
- Confirm intended production pages can be indexed.
- Verify HTTPS, redirects and security headers.
- Remove debug output and development-only settings.
- Confirm production environment variables and integrations.
- Verify backups and rollback procedure.
- Run critical user-journey smoke tests.
- Confirm monitoring/logging does not expose sensitive data.

Never leave production accidentally blocked from indexing or staging accidentally exposed.

---

## 14. HTML-specific QA gates

For HTML-first projects, the owner-provided **HTML Phase – Master Development & QA Checklist** remains mandatory in full.

Preserve it at:

`docs/reference/HTML_MASTER_QA_CHECKLIST.md`

The complete checklist includes:

- Section heading structure
- Section heights and responsive spacing
- Browser zoom testing
- Large desktop and small laptop
- Responsive device coverage
- Section layout and reusable components
- Accordion behavior
- Navigation
- Images and media
- Typography and fluid `clamp()`
- Horizontal overflow
- Accessibility
- Animation and motion
- Security headers
- HTML validation
- CSS quality
- JavaScript console errors
- Broken links
- Forms
- Beta/staging indexing protection
- PageSpeed and Core Web Vitals
- Performance optimization
- Console/network QA
- Footer and browser compatibility
- WordPress conversion readiness
- Visual and responsive QA
- Folder structure and Sass architecture
- Lenis integration
- Final release gates

Do not mark the HTML phase complete until every applicable mandatory gate has been executed and passed, or an exception has been explicitly approved and documented.

---

## 15. WordPress-specific QA gates

For WordPress projects, also follow `WORDPRESS_DEVELOPMENT_STANDARD.md`.

Verify:

- Correct template hierarchy and template selection
- Theme and plugin compatibility
- No direct edits to WordPress core or third-party plugin files
- Admin editing and publishing workflows
- Custom post types and taxonomies
- ACF/custom field persistence and rendering
- Role and capability enforcement
- Nonce verification for relevant state-changing actions
- Server-side validation, sanitization and output escaping
- Prepared queries or safe WordPress APIs
- Upload permissions and file safety
- Plugin/theme dependency and vulnerability status
- Cache behavior for logged-in and logged-out users
- No private data cached or exposed publicly
- Staging and production indexing behavior
- Backup, migration and rollback readiness

Test both the public website and the relevant WordPress admin workflows.

---

## 16. React / Next.js-specific QA gates

For React/Next.js projects, also follow `REACT_NEXTJS_APPLICATION_DEVELOPMENT_STANDARD.md`.

Verify:

- Lint, type check and production build
- Server/client component boundaries
- Hydration and runtime behavior
- Route loading, error and not-found states
- API route and server action authorization
- Server-side validation
- Environment variable exposure
- Authentication and session handling
- Role and object-level authorization
- Client/server data consistency
- Cache and revalidation behavior
- No private data leaked through server rendering or caching
- Supabase RLS and storage policies where used
- Laravel API authorization and validation where used
- Unit, integration and E2E tests for critical journeys
- Production build and deployment smoke tests

Do not treat a successful local development server as proof that the production build works.

---

## 17. Bug reporting and defect management

Every meaningful defect should have a reproducible record.

### Required bug report fields

- Bug ID
- Short, specific title
- Project and environment
- Page/route/component
- Build/commit/version
- Browser/device/viewport
- Preconditions and test account/role (no secrets)
- Steps to reproduce
- Expected result
- Actual result
- Severity and priority
- Reproducibility
- Screenshot/video/log evidence with sensitive data removed
- Related requirement/test case
- Suspected cause, if known
- Assigned owner/status
- Fix details
- Retest result and date

### Severity guidance

| Severity | Meaning |
|---|---|
| Critical | Security breach, data loss, major outage or core system unusable |
| High | Major feature or critical journey broken; no reasonable workaround |
| Medium | Feature partially broken or significant usability issue with workaround |
| Low | Minor visual, content or usability defect |

Severity and priority are not identical. A defect may be low severity but high priority due to launch or business impact. Record both where useful.

### Defect lifecycle

New → Triaged → Assigned → In Progress → Fixed → Retest → Closed

If retesting fails, reopen the defect with updated evidence. Do not close a bug solely because code was changed.

---

## 18. Evidence and reporting standards

QA reports must be factual, traceable and understandable to developers and stakeholders.

- Use screenshots or short recordings for visual and interaction defects.
- Capture the relevant viewport and state.
- Remove passwords, tokens, personal data and confidential information from evidence.
- Include exact URLs and environment labels where safe.
- Include console/network evidence for technical failures.
- Include actual test results and test date.
- Distinguish tested, not tested, blocked and not applicable.
- Link failures to bug IDs.
- Do not use a screenshot of a successful page as proof that all functionality passed.
- Do not report automated scans as complete manual QA.

### Standard test result values

- **Pass:** Executed and met expected result.
- **Fail:** Executed and did not meet expected result.
- **Blocked:** Could not execute due to a documented dependency or environment issue.
- **Not tested:** Not executed.
- **Not applicable:** Requirement does not apply; provide a short reason for important gates.

---

## 19. Release gates and go/no-go decision

A release decision must be based on risk and verified evidence.

### Minimum release gates

- [ ] Approved requirements and acceptance criteria are traceable to tests.
- [ ] Critical user journeys pass.
- [ ] No open Critical defects.
- [ ] No open High defects unless explicitly accepted by the authorized owner.
- [ ] Authentication and authorization checks pass.
- [ ] Applicable form validation cases pass.
- [ ] Security review is complete and critical findings are resolved.
- [ ] No unresolved critical runtime/build errors.
- [ ] No critical failed resources or broken links.
- [ ] Responsive and visual QA passes.
- [ ] Accessibility checks meet the agreed project standard.
- [ ] Performance results are measured and reported against targets.
- [ ] Staging/production indexing configuration is correct.
- [ ] Backup and rollback procedures are ready.
- [ ] Production smoke-test plan is ready.
- [ ] Graphify and project documentation are current.
- [ ] Known exceptions and residual risks are documented and approved.

### Release decision

- **Go:** Mandatory gates pass and residual risks are accepted.
- **Conditional go:** Only explicitly approved, non-critical exceptions remain, with owner, mitigation and follow-up recorded.
- **No-go:** Critical failures, unresolved security blockers, missing authorization, data-integrity risks or unverified deployment readiness remain.

Do not independently waive a project owner's mandatory acceptance criterion. Escalate the conflict and obtain a recorded decision.

---

## 20. Session-start and session-end QA responsibilities

### At session start

- Read project standards and status.
- Consult Graphify.
- Verify Ponytail is active.
- Identify current feature/bug and acceptance criteria.
- Inspect relevant source code and tests.
- Identify the safest appropriate checks before changing anything.

### During the session

- Test incrementally.
- Run relevant checks after meaningful changes.
- Review diffs and generated code.
- Re-test affected shared components and user journeys.
- Record defects and decisions.
- Run security checks when changes affect trust boundaries, data, permissions, dependencies or deployment.

### At session end

- Update Graphify with meaningful feature, defect, architecture and test changes.
- Update `PROJECT_STATUS.md`.
- Record tests actually run and results.
- Record unresolved defects, blockers and risks.
- Write exact next steps.
- Do not claim a test, audit, graph update or release gate passed unless verified.

**Core principle:** A project is not QA-complete because it looks finished. It is QA-complete only when the applicable requirements have been tested, failures are resolved or formally accepted, evidence is recorded, and the release decision is explicit.
