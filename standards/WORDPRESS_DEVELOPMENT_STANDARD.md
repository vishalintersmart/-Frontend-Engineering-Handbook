# WordPress Development Standard — HTML-to-WordPress Conversion

**Document type:** Reusable Claude Code project instruction  
**Applies to:** Every project whose approved frontend is converted into WordPress  
**Parent standard:** `CLAUDE_MASTER_STANDARD_HTML_TO_WORDPRESS.md`  
**Status:** Mandatory baseline; project-specific requirements may extend it but must not silently weaken it.

---

## 1. Relationship to the Master Standard

This document supplements Document 01, **HTML-to-WordPress Master Development Standard**. It does not replace it.

At the start of every WordPress session:

1. Read the root `CLAUDE.md`.
2. Read Document 01 and this document.
3. Read `docs/PROJECT_STATUS.md` and relevant architecture/design decisions.
4. Consult the Graphify knowledge graph to recover the current project structure, decisions, completed work, open issues and next steps.
5. Verify Ponytail is active and follow the documented session-start procedure.
6. Use Impeccable for design work and `security-audit` from the beginning.
7. Inspect the existing WordPress code, theme, plugins, database assumptions and deployment environment before changing anything.

Do not assume a plugin, theme, page builder, ACF field group, custom post type or integration exists. Inspect and verify first.

---

## 2. Conversion gate: approved HTML is the source of truth

WordPress conversion must begin from the approved HTML implementation and its supporting project documents.

Before conversion:

- Confirm that the HTML phase has passed its agreed approval/release gate.
- Review the final page inventory and approved section order.
- Review design references, typography, color tokens, spacing, interactions and responsive behavior.
- Review all forms, field validation cases, success/error states and integrations.
- Review the asset inventory and licensing/usage constraints.
- Review SEO metadata and staging indexing requirements.
- Review known defects, exceptions and outstanding owner decisions.

Create a conversion mapping document at `docs/WORDPRESS_CONVERSION_MAP.md`.

For each HTML page/section, record:

- Original HTML page and section
- WordPress destination (page, template, template part, block, field group, reusable pattern or other structure)
- Editable content requirements
- Dynamic data source, if any
- Assets and dependencies
- Interactions and behavior to preserve
- Acceptance/test criteria
- Conversion status

Do not redesign, rewrite approved content, remove functionality or change the user journey during conversion unless the owner approves it. If the HTML structure is unsuitable for a reliable WordPress implementation, explain the issue and propose the smallest safe change before proceeding.

---

## 3. WordPress architecture decision

Choose the implementation approach based on the project requirements, existing environment, maintainability, editor needs and approved design.

Evaluate the options before coding:

- Custom classic theme
- Custom block theme
- Existing client theme with controlled child-theme customization
- Block editor patterns/blocks
- ACF-powered templates/blocks, when appropriate and available
- A page builder only when explicitly required or approved

Do not introduce a page builder, framework, plugin or commercial dependency without a clear reason and owner approval where it changes cost, licensing, lock-in or maintenance.

Document the chosen approach and rationale in `docs/ARCHITECTURE.md`.

### Architecture principles

- Keep presentation, content, data access and business logic appropriately separated.
- Prefer WordPress APIs and established extension points over fragile workarounds.
- Use reusable template parts and components for repeated sections.
- Keep templates focused and avoid giant files containing unrelated page logic.
- Avoid modifying WordPress core.
- Avoid editing third-party plugin or parent-theme files directly.
- Use a child theme or custom theme/plugin for project-owned code as appropriate.
- Put site-wide functionality that must survive theme changes in a project plugin or a suitable custom plugin, not in a theme's `functions.php`.
- Avoid creating a custom plugin for a trivial one-off feature when a suitable existing project extension point is sufficient.
- Do not duplicate functionality already provided by WordPress or an approved plugin.

---

## 4. Theme and template organization

Use a clear, maintainable structure appropriate to the selected theme type.

A possible custom classic-theme structure:

```text
wp-content/
└── themes/
    └── project-theme/
        ├── style.css
        ├── functions.php
        ├── theme.json
        ├── index.php
        ├── front-page.php
        ├── home.php
        ├── page.php
        ├── single.php
        ├── archive.php
        ├── search.php
        ├── 404.php
        ├── header.php
        ├── footer.php
        ├── template-parts/
        │   ├── header/
        │   ├── footer/
        │   ├── sections/
        │   └── content/
        ├── assets/
        │   ├── css/
        │   ├── js/
        │   ├── images/
        │   ├── icons/
        │   └── fonts/
        ├── src/
        │   └── scss/
        ├── inc/
        │   ├── setup.php
        │   ├── enqueue.php
        │   ├── helpers.php
        │   ├── post-types.php
        │   ├── taxonomies.php
        │   └── integrations.php
        └── languages/
```

This is an example, not a requirement to create every file. Use only files needed by the project.

For a block theme, follow the appropriate WordPress block-theme structure, including `theme.json`, templates, template parts, patterns and blocks where required.

### Template hierarchy

- Use the WordPress template hierarchy correctly.
- Keep `front-page.php`, `home.php`, `page.php`, `single.php`, archive and taxonomy templates distinct where their roles differ.
- Use specific templates only when the page type requires them.
- Do not duplicate entire templates when a reusable template part or data-driven template can serve the requirement.
- Verify template selection on the actual WordPress installation.

### Template parts and components

Create reusable template parts for repeated design patterns such as:

- Header and navigation
- Footer
- Breadcrumbs
- Section headings
- Buttons and CTA blocks
- Cards and card grids
- Testimonials
- Service/category listings
- Blog/article cards
- Accordions and tabs
- Forms and notices

Keep component markup, styling and behavior consistent with the approved HTML design. Avoid a universal component with dozens of unrelated conditional options; split components when their responsibilities differ.

---

## 5. Content modeling and editor experience

The WordPress admin must be usable by the people who will maintain the website.

Before building fields, identify:

- Which content is global/site-wide
- Which content belongs to a page
- Which content repeats
- Which content needs filtering or archives
- Which content is relational (for example, a service connected to a location)
- Which content is fixed/static by design
- Which content should be editable by the client
- Which content should remain developer-controlled

### Pages and custom post types

- Use Pages for standalone content.
- Use Posts for editorial/blog content where appropriate.
- Use custom post types only when content has a distinct content model, lifecycle or archive/query behavior.
- Use taxonomies for meaningful classification and filtering.
- Use clear, stable, human-readable labels and slugs.
- Set appropriate archive, REST API and rewrite behavior based on actual requirements.
- Avoid creating a custom post type for every visual section.
- Avoid storing structured repeatable content in a single unstructured text blob.

### ACF / custom fields

Use ACF Pro or another approved field solution only when it is installed, licensed, available and justified by the project.

When using ACF:

- Use clear field names and labels.
- Use stable field keys/names and consistent naming conventions.
- Group fields logically by page, component or content type.
- Use required fields and sensible instructions.
- Set appropriate return formats and relationship constraints.
- Use repeaters/flexible content only when the editor genuinely needs that flexibility.
- Avoid deeply nested repeaters and unnecessarily complex field structures.
- Add sensible defaults and fallback behavior.
- Escape output according to context.
- Export/version-control field groups using the supported project workflow where possible.
- Document field groups and their template consumers.
- Do not assume field groups are deployed just because they exist in a developer's local database.

### Editor experience

- Make editable fields obvious and understandable to non-developers.
- Use meaningful preview labels and instructions.
- Avoid exposing technical settings unnecessarily.
- Prevent editors from accidentally breaking the approved layout where practical.
- Ensure empty fields have deliberate fallback/visibility behavior.
- Test editing, saving, previewing and publishing as the intended editor role.
- Preserve the ability to update content without requiring code changes for routine content tasks.

---

## 6. WordPress coding standards and PHP quality

Follow current WordPress coding conventions and the conventions already established by the project.

- Use PHP versions supported by the actual hosting environment and project dependencies.
- Use strict, readable, maintainable PHP.
- Keep functions focused and avoid unnecessary global state.
- Prefix project functions, constants, hooks and custom identifiers to prevent naming collisions, or use an appropriate namespace/class structure.
- Avoid generic function names.
- Use WordPress APIs instead of direct database manipulation when an API exists.
- Use `WP_Query`, query helpers and appropriate APIs for content retrieval.
- Reset post data when required after custom queries.
- Avoid expensive queries inside loops.
- Avoid repeated queries for the same data.
- Escape output at the point of rendering.
- Sanitize and validate incoming data at the appropriate boundary.
- Use translation functions for user-facing strings where multilingual support is required or expected.
- Avoid deprecated WordPress functions and APIs.
- Do not suppress errors to hide defects.
- Do not use `eval()` or execute untrusted input.
- Do not hardcode environment-specific URLs, credentials or filesystem paths into reusable code.
- Add comments for non-obvious decisions, not for every line.

### Output escaping

Use context-appropriate WordPress escaping functions, for example:

- `esc_html()` for plain text
- `esc_attr()` for HTML attributes
- `esc_url()` for URLs
- `wp_kses_post()` or a deliberately defined allowlist for permitted post HTML

Do not assume that content from the WordPress admin, ACF or an API is automatically safe to print in every context.

### Input validation and sanitization

- Validate that incoming data matches the expected type, format, range and business rules.
- Sanitize after validation as appropriate to the data type.
- Use the supplied Field Validation Checklist for applicable form fields.
- Use server-side validation for all security-relevant input.
- Never treat client-side validation as a security boundary.
- Use prepared queries for custom SQL; prefer WordPress APIs where possible.

---

## 7. WordPress security requirements

Run the `security-audit` skill at project setup, during implementation, after significant changes and before release.

### Forms and state-changing actions

- Use nonces for relevant state-changing requests and verify them server-side.
- Check user capabilities/authorization separately; a nonce is not authorization.
- Validate and sanitize all input.
- Escape output.
- Use prepared SQL queries.
- Protect against CSRF, XSS, SQL injection, privilege escalation and insecure direct object references.
- Prevent unauthorized access to private or restricted content.
- Rate-limit or add spam protection to public forms where appropriate.
- Prevent duplicate submissions where applicable.
- Return safe, useful error messages without exposing secrets or stack traces.

### Authentication and permissions

- Use WordPress authentication and capability APIs.
- Apply least privilege.
- Do not rely only on hiding admin controls in the UI.
- Check capabilities on the server before performing privileged actions.
- Do not hardcode administrator credentials or create hidden backdoor accounts.
- Avoid custom authentication implementations unless explicitly required and reviewed.

### File uploads

- Validate file type, extension, MIME type and size.
- Use safe upload handling and WordPress APIs where appropriate.
- Do not trust the browser-provided filename or MIME type.
- Restrict executable or dangerous file types.
- Use safe filenames and storage rules.
- Check authorization before accepting or retrieving protected files.
- Prevent path traversal and unsafe direct file access.

### Plugins, themes and dependencies

- Inventory installed plugins, themes and versions.
- Remove unused plugins/themes only with owner approval and after checking dependencies.
- Keep dependencies maintained and update them through a tested process.
- Review plugin/theme provenance and known vulnerabilities.
- Avoid nulled, pirated or untrusted extensions.
- Do not edit vendor or plugin source files directly.
- Document any exception or accepted risk.

### Configuration and server

- Keep secrets outside source control.
- Use secure environment configuration.
- Disable public debug output in production.
- Protect backups, logs, configuration files and database exports.
- Verify HTTPS and appropriate security headers.
- Restrict directory listing and sensitive file access.
- Review file permissions and ownership.
- Verify CORS and caching rules where applicable.
- Use staging authentication for confidential beta environments.

---

## 8. Asset and frontend integration

Preserve the approved HTML design and behavior while integrating it into WordPress.

- Reuse the approved assets and optimized formats.
- Keep asset paths environment-safe using WordPress functions.
- Enqueue CSS and JavaScript using WordPress enqueue APIs.
- Do not hardcode theme asset URLs throughout templates.
- Load scripts/styles only where needed where practical.
- Avoid loading the same library multiple times.
- Use dependency declarations and appropriate script loading strategies.
- Ensure scripts work with WordPress page rendering and any supported caching/minification setup.
- Keep JavaScript behavior resilient when optional content is absent.
- Avoid inline event handlers and unsafe inline script generation.
- Keep accessible interaction behavior from the HTML phase.
- Ensure mobile navigation, accordions, forms, tabs and other interactions work after conversion.

### Sass and compiled assets

- Preserve the approved Sass organization where practical.
- Compile SCSS to production CSS.
- Do not make the production site depend on Sass compilation in the visitor's browser.
- Keep source maps and development-only tooling out of public production output unless deliberately configured.
- Use a reproducible build process and document its commands.
- Avoid committing generated files inconsistently; follow the project's chosen source/build policy.

### GSAP, ScrollTrigger, Anime.js and Lenis

- Include only libraries required by the approved interactions.
- Avoid loading multiple animation libraries for the same simple effect without a clear reason.
- Initialize libraries once and clean up event handlers/instances correctly.
- Synchronize Lenis and ScrollTrigger where both are used.
- Respect reduced-motion preferences.
- Test with caching, minification and script defer/delay configurations enabled.
- Ensure interactions remain functional if non-essential animation scripts fail.

---

## 9. WordPress performance and PageSpeed

Target Google PageSpeed Insights Performance **100 on mobile and desktop**, consistent with Document 01. This is a measured target, not a guarantee.

### WordPress-specific performance checks

- Use appropriately sized responsive images and modern formats.
- Avoid loading original full-resolution images when smaller derivatives are suitable.
- Use WordPress image size/srcset functionality appropriately.
- Set width/height or aspect-ratio to reduce layout shift.
- Lazy-load below-the-fold images where appropriate.
- Do not lazy-load the actual above-the-fold LCP image unnecessarily.
- Avoid excessive plugins and duplicate functionality.
- Avoid expensive queries and unnecessary database work.
- Cache suitable page, object and browser resources based on the hosting architecture.
- Use a CDN where justified and configured correctly.
- Optimize fonts and avoid excessive font variants.
- Reduce render-blocking CSS/JS.
- Defer/delay non-critical scripts only after verifying functionality.
- Avoid loading large libraries site-wide when only one page needs them.
- Review third-party scripts, embeds and tracking.
- Test logged-out visitor performance, not only the authenticated WordPress admin view.

### Caching compatibility

- Test forms, logged-in states, personalized content, nonces, carts and other dynamic functionality with the chosen cache configuration.
- Do not cache private or user-specific responses publicly.
- Verify cache invalidation after content changes.
- Check that minification, combination, defer and delay features do not break scripts or styles.
- Record the actual plugin/server/CDN cache configuration.

### Measurement

Run PageSpeed Insights on representative public pages, on mobile and desktop. Record:

- URL and environment
- Date/time and test conditions
- Mobile score
- Desktop score
- LCP, INP, CLS and supporting metrics where available
- Main diagnostics
- Optimizations performed
- Remaining blockers

Never fabricate a 100 score. If a target is not achieved, report the measured result and remaining cause.

---

## 10. SEO and beta-to-production transition

During beta/staging:

- Keep the agreed noindex/nofollow/noarchive directives.
- Apply staging robots policy where appropriate.
- Use access controls for private beta content.
- Verify directives on actual rendered pages and server behavior.
- Do not expose staging credentials or private preview URLs in public documentation.
- Avoid accidentally allowing staging pages to be indexed.

Before production:

- Review page titles, meta descriptions and social metadata.
- Verify canonical URLs.
- Review XML sitemap generation and contents.
- Review robots.txt and robots meta directives.
- Remove staging-only noindex restrictions when production should be indexed.
- Verify redirects and permalink structure.
- Check internal links and image alt text.
- Verify structured data only where accurate and appropriate.
- Test 404 behavior and redirects.
- Check duplicate pages and attachment/archive indexing behavior as relevant.
- Confirm that production is not accidentally blocked.

Do not use `robots.txt` as a security mechanism. Confidential beta sites need access control.

---

## 11. Accessibility and editor-facing quality

- Use semantic HTML in PHP templates and blocks.
- Preserve correct heading hierarchy.
- Associate form labels and errors with controls.
- Ensure keyboard navigation and visible focus.
- Provide accessible names for icon-only controls.
- Use appropriate ARIA only when native HTML semantics are insufficient.
- Ensure menus, accordions, dialogs and tabs support keyboard and assistive technology.
- Maintain sufficient color contrast.
- Respect reduced motion.
- Ensure admin editing controls and content previews are understandable.
- Test with keyboard-only interaction and appropriate automated accessibility checks.

---

## 12. WordPress testing and QA

Do not mark conversion complete based only on the homepage looking correct.

### Functional checks

- Every page and template renders correctly.
- Menus and nested menus work.
- Links, buttons, breadcrumbs and CTAs work.
- Dynamic content, archives, taxonomies and pagination work where applicable.
- Forms validate on client and server.
- Success, error, loading and empty states work.
- Media and downloads work.
- Search works if included.
- 404 and redirect behavior is correct.
- Admin editing and publishing workflows work.
- User roles and permissions behave correctly.
- Email/API/third-party integrations work in the target environment.
- No content is unintentionally lost during conversion.

### Technical checks

- No unresolved PHP fatal errors or warnings.
- No unresolved JavaScript console errors.
- No critical failed network requests.
- No unexpected 404/500 responses.
- No broken images, fonts or stylesheets.
- No unintended horizontal overflow.
- No HTML validation errors in rendered output.
- No critical accessibility issues.
- No security-audit blockers.
- No known vulnerable or unnecessary dependencies without documented approval.

### Responsive and visual checks

Test the same viewport and zoom coverage required by Document 01:

- Large desktop
- Desktop
- Small laptop
- Tablet landscape and portrait
- Large mobile
- Small mobile
- Browser zoom 75%, 80%, 90%, 100%, 110%, 125% and 150%

Compare the WordPress output with the approved HTML reference. Check section order, content, typography, colors, spacing, images, component states, animation and responsive behavior.

### Regression checks

After changes to a shared template, component, plugin, theme function or global stylesheet:

- Identify all pages that use the changed component.
- Re-test affected pages and flows.
- Check desktop and mobile behavior.
- Check forms and interactive states where relevant.
- Update the conversion map, Graphify and project status.

---

## 13. WordPress deployment and environment management

Maintain separate development, staging and production environments where the project supports them.

Before deployment:

- Confirm the target environment and deployment method.
- Confirm a recent, restorable backup exists.
- Confirm database and file backup scope.
- Verify required PHP/WordPress/plugin versions against the target host.
- Verify environment-specific URLs and configuration.
- Check `.gitignore` and ensure secrets, uploads, backups, caches and local-only files are not committed unintentionally.
- Review database migration and search/replace requirements.
- Use safe serialization-aware URL replacement methods; do not run blind SQL string replacement on serialized data.
- Verify file permissions and ownership.
- Clear relevant caches after deployment.
- Verify HTTPS, redirects, canonical URLs and indexing directives.
- Run smoke tests on the deployed environment.
- Confirm forms, email, APIs, media and critical user journeys.
- Record the deployment commit/version and rollback approach.

Never deploy to production, overwrite a live database, delete files or change DNS without explicit owner approval.

### Rollback readiness

Document:

- Last known good deployment/version
- Database backup location and timestamp
- Files backup location and timestamp
- Restoration procedure
- Person authorized to approve rollback
- Known data-loss implications of restoring a backup

A backup is not considered verified until the restoration method is understood and, where practical, tested in a safe environment.

---

## 14. WordPress documentation and Graphify updates

Maintain these documents as relevant:

```text
docs/
├── PROJECT_STATUS.md
├── ARCHITECTURE.md
├── DESIGN_DECISIONS.md
├── WORDPRESS_CONVERSION_MAP.md
├── CONTENT_MODEL.md
├── FIELD_GROUPS.md
├── API_AND_INTEGRATIONS.md
├── ACCESS_AND_ENVIRONMENT.md
├── DEPLOYMENT_AND_ROLLBACK.md
├── SECURITY_REVIEW.md
├── PERFORMANCE_REPORT.md
├── QA_REPORTS/
└── reference/
    ├── HTML_MASTER_QA_CHECKLIST.md
    └── FIELD_VALIDATION_CHECKLIST.md
```

Do not create empty documents just to satisfy a folder list. Create and maintain documents when the relevant information exists.

Update Graphify after meaningful changes to:

- Theme and plugin architecture
- Templates and template parts
- Blocks and reusable components
- Pages and content models
- ACF field groups and relationships
- Forms and validation
- APIs and integrations
- Security controls
- Performance decisions
- Deployment configuration
- Bugs, fixes and outstanding work

At each session end, update `PROJECT_STATUS.md` with completed work, current state, blockers and the exact next actions.

Do not put credentials or secret values in these documents or in Graphify.

---

## 15. WordPress definition of done

The WordPress conversion is complete only when all applicable requirements below have been verified:

- [ ] Approved HTML pages and sections are mapped to WordPress structures.
- [ ] The selected theme/block/plugin architecture is documented.
- [ ] Reusable templates and components are implemented appropriately.
- [ ] Required content is editable through the agreed admin workflow.
- [ ] Custom fields, post types and taxonomies work as specified.
- [ ] Approved visual design and content are preserved.
- [ ] All required interactions and user journeys work.
- [ ] Forms pass the applicable field validation test cases on client and server.
- [ ] Security review has been run and critical findings resolved.
- [ ] Authorization, nonces, sanitization, escaping and prepared queries are correct where applicable.
- [ ] No unresolved critical PHP or JavaScript errors remain.
- [ ] No critical failed resources or broken links remain.
- [ ] Responsive and browser zoom checks pass.
- [ ] Accessibility checks pass to the agreed project standard.
- [ ] Staging indexing protection is verified.
- [ ] Production SEO/indexing settings are reviewed before launch.
- [ ] PageSpeed mobile and desktop results are measured and reported against the target.
- [ ] Cache behavior and logged-out visitor performance are tested.
- [ ] Backups, deployment and rollback procedures are documented.
- [ ] Production deployment is approved and smoke-tested.
- [ ] Graphify and project status documents are current.
- [ ] Known exceptions and accepted risks are documented and approved.

**Do not mark a failed target as passed.** Report the actual state and obtain approval for any exception.

---

## 16. Instruction for Claude

When converting the approved HTML website to WordPress:

1. Follow Document 01 and this WordPress standard.
2. Inspect the approved HTML project before changing anything.
3. Produce and review `WORDPRESS_CONVERSION_MAP.md`.
4. Propose the theme/content/field architecture and obtain approval for material architectural decisions.
5. Convert in small, verifiable stages.
6. Preserve approved content, visual design, responsiveness and behavior.
7. Apply security-audit and Ponytail throughout implementation.
8. Update Graphify and project documents as the conversion progresses.
9. Run the applicable WordPress QA and release gates.
10. Do not deploy or make destructive production changes without explicit approval.

**Core principle:** WordPress must be a maintainable, secure, editable implementation of the approved website—not a rushed copy of static HTML and not an excuse to change the approved design or functionality.
