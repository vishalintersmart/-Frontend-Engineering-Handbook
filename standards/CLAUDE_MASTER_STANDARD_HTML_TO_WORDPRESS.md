# Master Project Standard — HTML First, WordPress Later

**Document type:** Reusable Claude Code project instruction  
**Applies to:** Every project that starts as a custom HTML website and is later converted to WordPress  
**Owner:** Project owner / development lead  
**Status:** Mandatory baseline; project-specific requirements may extend it but must not silently weaken it.

---

## 1. How Claude must use this document

At the beginning of every Claude Code session:

1. Read this document before making project changes.
2. Read the project root `CLAUDE.md` and the current project status/next-actions document.
3. Check the Graphify knowledge graph and its project instructions. Use the graph to understand the current architecture, decisions, completed work, open issues, dependencies and next steps.
4. Confirm that the Ponytail skill is installed and activate it using the skill's documented mechanism. It must be active for every session and used during implementation and review. Do not merely assume it is active.
5. Confirm the relevant design, frontend and security skills are available. Use the installed `impeccable` skill for design work and the `security-audit` skill from the beginning of the project, not only at release.
6. Before implementing a new feature, inspect the existing code and graph for an existing component, pattern or decision that should be reused.
7. Do not begin substantial implementation until the project requirements and supporting documents supplied by the owner have been reviewed.

If a required skill is missing, unavailable or cannot be activated, report that clearly. Do not pretend it ran. Explain the installation or configuration step needed and continue only with an explicitly stated fallback.

### Session-end procedure

Before ending a session or handing work to another session:

- Update the Graphify graph with meaningful new entities, relationships, architecture changes, decisions, features, bugs, fixes and dependencies.
- Update `docs/PROJECT_STATUS.md` with completed work, current state, pending work, blockers and exact next steps.
- Update relevant architecture/API/schema/design documents when they changed.
- Record important decisions and their rationale. Do not dump the entire chat transcript into memory files.
- Verify that the project can be understood from the maintained graph and concise project documents without relying on the previous chat.
- Never claim an update was completed unless the files/graph were actually updated and checked.

---

## 2. Ponytail — mandatory simplicity discipline

Ponytail must be active by default in every Claude Code session for this project.

- Verify the installed Ponytail skill/plugin and its documented activation command or configuration.
- Configure persistent project/user-level activation where the supported Claude Code mechanism permits it.
- At session start, verify activation; if it is not active, activate it before coding.
- Apply its simplicity review before implementation and after meaningful changes.
- Prefer the smallest complete, maintainable solution.
- Reuse existing code and dependencies where suitable.
- Avoid unnecessary abstractions, components, packages, configuration, files and duplicated logic.
- Do not add a dependency when native platform functionality or an existing dependency is sufficient.
- Do not sacrifice security, accessibility, validation, reliability or maintainability in the name of fewer lines.
- Do not remove necessary safeguards or tests merely to make an implementation shorter.

**Acceptance:** Claude must state whether Ponytail was verified active at session start. Never report it as active based only on an assumption.

---

## 3. Graphify — persistent project knowledge

Use Graphify to build and maintain a knowledge graph for the project.

### Initial graph

After reviewing the requirements and existing repository, create the graph. It should capture, where applicable:

- Project purpose, scope and stakeholders
- Page and section inventory
- User journeys and functional requirements
- Design references and approved visual decisions
- Frontend architecture, folder structure and component relationships
- Sass architecture, design tokens and breakpoints
- JavaScript modules and third-party libraries
- Forms, fields, validation rules and submission flows
- Integrations, APIs and data flows
- Security controls and deployment environments
- HTML-to-WordPress conversion plan
- Completed features, known bugs, unresolved questions and next actions

### Keep it current

Update the graph whenever a feature is added, edited, removed or materially changed; whenever an architecture or design decision changes; and whenever a bug, integration, dependency or deployment change affects the project.

Do not regenerate the graph blindly if the tool supports incremental updates. Follow the installed Graphify skill's documented workflow and verify the result.

### New-session recovery

At the start of a new session, read the graph first for project context, then inspect only the relevant source files. Do not reread every file or every historical note unnecessarily. The graph is a navigation and context aid, not a substitute for verifying source code.

---

## 4. Credentials and secrets — strict security rule

The owner may provide hosting, cPanel, SSH, GitHub repository, GitHub PAT, database, SMTP, API and deployment credentials.

**Never store raw credentials, passwords, private keys, access tokens, PATs, cookies, recovery codes or API secrets in:**

- `CLAUDE.md`
- Graphify nodes or graph exports
- README files
- General Markdown notes
- Source code
- Git-tracked configuration
- Chat summaries or project status documents

Instead:

1. Store secrets in an approved password manager or secret manager, or in a local `.env` file that is excluded from Git.
2. Add the appropriate secret files and patterns to `.gitignore` before entering credentials.
3. Provide a safe `.env.example` containing variable names and placeholders only.
4. Reference the secret by variable name and secure storage location in project documentation, never by its value.
5. Use the minimum permissions required, and prefer short-lived or scoped credentials.
6. Never print secrets in terminal output, logs, screenshots, generated reports or commits.
7. If a secret is accidentally exposed, stop using it and advise the owner to rotate/revoke it.
8. Do not upload credentials to Graphify, GitHub, issue trackers or external services.

Create `docs/ACCESS_AND_ENVIRONMENT.md` with non-secret information only: service name, environment, account/permission owner, where the secret is stored, variable name, access method and rotation notes. Ask before saving or transmitting credentials to any external service.

---

## 5. Beta / staging indexing protection

The initial website is a beta/development site. Prevent unintended search-engine indexing and crawling from the beginning.

Use the appropriate staging controls, including:

- A `noindex, nofollow, noarchive` robots meta directive on staging pages.
- A staging `robots.txt` policy such as `User-agent: *` / `Disallow: /`, where appropriate.
- Server-level access restriction or authentication where appropriate.
- Verify actual response headers and rendered page directives.
- Check that staging protection is applied to all relevant page templates and routes.

Important: `robots.txt` is not a security mechanism and does not guarantee that a URL will never appear in search results. Use access control for confidential beta content. A `noindex` directive must be crawlable for search engines to see it.

Before production launch, deliberately review and remove staging-only restrictions, check canonical URLs, metadata, sitemap and robots directives, and verify that production can be indexed as intended. Never accidentally leave production blocked.

---

## 6. Senior-level design quality — no generic AI-looking UI

Every designed element must look intentionally art-directed by an experienced product/web designer.

Do not default to generic AI-generated design patterns, including:

- Decorative eyebrow badges or pill labels added without a real content purpose
- Random gradients, excessive glow, glassmorphism or neon accents
- Arbitrary purple/blue AI-style palettes
- Generic font combinations or fashionable fonts chosen without brand reasoning
- Repeated rounded cards for every content type
- Unnecessary icons, badges, dividers, shadows or decorative blobs
- Predictable template-like hero layouts
- Excessive centered content or identical section patterns
- Unnecessary animations or motion added only to make a page look busy

Use the supplied brand, content, audience and references to make deliberate decisions about typography, color, grid, spacing, hierarchy, imagery, interaction and motion. Restraint and clarity are preferred over decoration.

Do not use an eyebrow element by default. The HTML checklist contains a reusable section-heading pattern with an optional eyebrow; use that element only when the approved design and content genuinely call for it.

### Reference-first design workflow

Before designing each major page or section:

1. Tell the owner: **“Look up Refero for SaaS dashboard / login / checkout refs”** when the page type is relevant.
2. Ask the owner to share selected references or screenshots when the reference source requires their input.
3. Study the selected references for layout, hierarchy, typography, color, spacing, component behavior and responsive treatment.
4. Reuse the design pattern, not the original site's branding, assets or exact pixel composition.
5. Record approved references and extracted design decisions in the project documentation/graph.
6. Then implement.

Use these references as appropriate:

- Headers/navigation: https://www.navbar.gallery/
- Hero sections: https://supahero.io/
- CTA patterns: https://www.cta.gallery/
- Footers: https://www.footer.design/
- 3D icons: https://3dicons.co/
- Cinematic scroll sites: https://www.scrolltide.co/
- General visual styles and product UI: https://styles.refero.design/

Reference instructions:

- “Build a landing page for [X]. Use Refero for three hero and pricing references first.”
- “Find a style like Linear or Stripe.” Extract the relevant design principles—palette, typography, spacing, density and interaction—rather than copying their UI.
- For UX flows, study established product patterns for onboarding, empty states, settings, forms and checkout. Adapt the pattern to the actual requirements.

Pair references with the installed `impeccable` and relevant frontend-design skills. References first, implementation second.

---

## 7. Required design and frontend tools/skills

Use the following where relevant and compatible with the actual project stack:

- **Impeccable:** mandatory for design critique and design refinement.
- **shadcn:** use the installed shadcn skill/MCP for compatible React/Next.js projects and components. For a plain static HTML project, do not introduce React or shadcn dependencies solely to satisfy this rule. Reproduce suitable design-system patterns in semantic HTML/Sass when that is the agreed stack.
- **GSAP / ScrollTrigger:** use the installed GSAP skill/resources for sophisticated scroll-linked motion when the design calls for it. Reference: https://github.com/greensock/gsap-skills
- **Anime.js:** use for suitable lightweight UI/micro-interactions when it adds value. Avoid loading both animation libraries for the same simple effect without a clear reason.
- **Lenis:** use for smooth scrolling when appropriate; follow the dedicated checklist below and ensure synchronization with ScrollTrigger.
- **security-audit:** run from the start, and repeat after meaningful changes and before deployment.

Before using any skill, MCP or library, check that it is installed and read its current documentation. Do not invent skill names, commands or APIs. Do not install unnecessary packages without explaining why.

---

## 8. HTML project structure and Sass architecture

Build the HTML phase as a maintainable frontend system intended for later WordPress conversion—not as a disposable static mockup.

Use a clean structure similar to:

```text
project/
├── index.html
├── about.html
├── services.html
├── contact.html
├── assets/
│   ├── images/
│   ├── icons/
│   ├── videos/
│   ├── fonts/
│   └── documents/
├── css/
│   └── main.css
├── scss/
│   ├── main.scss
│   ├── abstracts/
│   │   ├── _variables.scss
│   │   ├── _mixins.scss
│   │   ├── _functions.scss
│   │   └── _breakpoints.scss
│   ├── base/
│   │   ├── _reset.scss
│   │   ├── _typography.scss
│   │   └── _base.scss
│   ├── components/
│   │   ├── _buttons.scss
│   │   ├── _cards.scss
│   │   ├── _section-heading.scss
│   │   ├── _accordion.scss
│   │   ├── _forms.scss
│   │   └── _navigation.scss
│   ├── layout/
│   │   ├── _header.scss
│   │   ├── _container.scss
│   │   ├── _sections.scss
│   │   └── _footer.scss
│   ├── pages/
│   │   ├── _home.scss
│   │   ├── _about.scss
│   │   └── _contact.scss
│   └── vendors/
├── js/
│   ├── main.js
│   └── components/
│       ├── accordion.js
│       ├── navigation.js
│       └── animation.js
├── docs/
│   ├── PROJECT_STATUS.md
│   ├── ARCHITECTURE.md
│   ├── DESIGN_DECISIONS.md
│   ├── ACCESS_AND_ENVIRONMENT.md
│   └── QA_REPORTS/
├── .gitignore
├── .env.example
└── README.md
```

Adapt the structure to project size and tooling, but retain the separation of concerns.

Rules:

- `main.scss` is the Sass entry point; compile it to CSS. HTML loads compiled CSS, not SCSS.
- Centralize color, typography, spacing, dimensions and breakpoint tokens.
- Use reusable mixins/functions where they genuinely reduce duplication.
- Organize Sass into abstracts, base, components, layout, pages and vendors as appropriate.
- Use clear, consistent class naming (BEM where suitable).
- Keep page-specific styling separate from shared component styling.
- Keep JavaScript separate from HTML and split reusable behavior into modules where useful.
- Avoid giant unstructured stylesheets, excessive inline styles and duplicate rules.
- Use semantic HTML; HTML determines meaning and CSS determines appearance.
- Use reusable section headings, buttons, cards, containers, forms, navigation, breadcrumbs, accordions, tabs, CTA blocks and footer patterns where repeated.

### Responsive layout and typography

- Prefer natural content-driven heights. Avoid fixed heights that clip content.
- Use responsive spacing with `clamp()` where appropriate.
- Use fluid typography with bounded `clamp(min, preferred, max)` values where suitable.
- Centralize breakpoints and test intermediate widths.
- Prevent unintended horizontal overflow.
- Avoid fragile absolute positioning for primary layout.
- Test large desktop, desktop, small laptop, tablet landscape/portrait, large mobile and small mobile.
- Test browser zoom at 75%, 80%, 90%, 100%, 110%, 125% and 150%.
- Check section gaps, clipping, overlap, navigation, hero proportions, image whitespace and content visibility.

### Accordion and navigation requirements

Unless the approved design explicitly requires otherwise:

- Only one accordion item should remain open at a time.
- Opening a new item closes the previous item.
- Animation is smooth, content is not clipped, and height adapts to content.
- Keyboard interaction, focus and mobile behavior work.
- Desktop/mobile navigation, dropdowns, nested menus, active states and closing behavior work without overflow.

### Images, media and typography

- Use correct assets, aspect ratios, object-fit and object-position.
- Add meaningful alt text; decorative images use empty alt text.
- Optimize image dimensions and formats.
- Avoid font-related layout shifts.
- Verify font family, weights, line heights, letter spacing, responsive wrapping and readability.

---

## 9. Forms and strict field validation

Every form and input must follow the supplied **Field Validation Checklist**. Treat its test cases and expected outcomes as mandatory baseline cases. Do not silently omit, relax or reinterpret them.

The supplied checklist covers Name, Phone, Email, Message and Subject, including empty/whitespace inputs, length boundaries, Unicode, valid punctuation, invalid characters, script injection attempts, SQL injection attempts and other malformed inputs.

For each field:

1. Read the complete supplied field checklist before implementing the form.
2. Map each field to the relevant test cases and expected results.
3. Implement client-side validation for immediate feedback.
4. Implement equivalent server-side validation; client-side validation alone is not security.
5. Trim surrounding whitespace where the checklist expects it.
6. Reject whitespace-only values.
7. Use field-specific allow/deny rules and sensible length limits based on the checklist and project requirements.
8. Preserve valid Unicode and legitimate punctuation where the checklist expects acceptance.
9. Render user input safely; never inject untrusted input as HTML.
10. Use parameterized database queries and context-appropriate output encoding. Do not rely on regex alone to prevent SQL injection or XSS.
11. Provide clear, accessible field-level error messages and a usable success state.
12. Prevent duplicate submissions and show loading state.
13. Test keyboard use, mobile layout, reset behavior, spam protection and actual backend/API responses.

Create a validation test matrix for every form. Execute every applicable supplied test case and record Pass/Fail with evidence. If a field type or business requirement differs from the supplied checklist, ask the owner before changing expected behavior.

---

## 10. Security — from project start

Use the installed `security-audit` skill at project initialization, during implementation reviews, before HTML approval, during WordPress conversion and before production release.

Check, as applicable:

- Input validation and output encoding
- XSS, SQL injection and template injection risks
- CSRF protections for state-changing requests
- Authentication, authorization and session handling
- File upload validation, size/type restrictions and storage safety
- Secret and credential exposure
- Dependency vulnerabilities and unnecessary packages
- HTTPS and mixed content
- Secure cookies and appropriate response headers
- Content Security Policy
- Strict-Transport-Security
- X-Content-Type-Options: nosniff
- X-Frame-Options or an appropriate CSP `frame-ancestors` policy
- Error/debug information exposure
- Directory listing and sensitive-file exposure
- CORS configuration where applicable
- Rate limiting and spam protection where applicable

Security headers must be verified in actual HTTP responses at the server/CDN layer where required; an HTML meta tag is not a substitute for a response header.

Do not blindly copy a restrictive CSP or HSTS policy. Test required assets, APIs, embeds and subdomains, and understand deployment implications before enabling policies. Report any unresolved risk honestly.

---

## 11. Lenis smooth-scrolling requirements

Use Lenis when appropriate to the approved design, not automatically when it harms usability.

- Smooth scrolling should feel natural and responsive, not sluggish.
- Anchor links, keyboard scrolling, back-to-top, sticky headers, menus and interactive elements must continue to work.
- Synchronize Lenis with GSAP ScrollTrigger using the documented integration.
- Avoid duplicate initialization; handle cleanup correctly.
- Respect `prefers-reduced-motion`.
- Keep native scrolling usable if the script fails.
- Test mouse wheel, trackpad, keyboard and touch scrolling.
- Verify no scroll locking, layout shift, overflow, flicker or console errors.
- Test desktop, laptop, tablet and mobile.

---

## 12. HTML QA checklist — mandatory, no skipped items

The owner supplied a separate document titled **HTML Phase – Master Development & QA Checklist**. Preserve it as a project reference and follow every applicable item. Do not replace it with a shorter generic checklist.

At project setup, place a copy in `docs/reference/HTML_MASTER_QA_CHECKLIST.md`. Also place the supplied field validation document in `docs/reference/FIELD_VALIDATION_CHECKLIST.md`.

If the supplied files are not present in the repository, ask the owner to make them available. Do not claim that a checklist was copied or executed if it was not.

The HTML checklist includes, among other things:

- Semantic heading structure and reusable section-heading patterns
- Content-driven section heights and responsive spacing
- Browser zoom testing from 75% to 150%
- Large desktop, small laptop, tablet and mobile testing
- Reusable components
- Accordion and navigation behavior
- Image/media and typography QA
- No unintended horizontal overflow
- Accessibility
- Motion and reduced-motion handling
- Four required security headers
- HTML validation with zero errors
- CSS quality review
- Zero unresolved console errors
- Broken-link checks
- Form testing
- Beta/staging noindex and nofollow protection
- PageSpeed Insights and Core Web Vitals
- Network and resource QA
- Footer and browser compatibility
- WordPress/CMS conversion readiness
- Final visual and responsive QA
- Standard folder structure and Sass architecture
- Lenis integration
- Fluid typography
- Performance and load-time targets

### PageSpeed and performance targets

Target Google PageSpeed Insights Performance **100 on both mobile and desktop**. This is a target, not a score to claim without measurement.

- Run actual PageSpeed tests and save/report the measured results.
- Target load time under 3 seconds under representative conditions.
- Aim for good Core Web Vitals: LCP ≤ 2.5s, INP ≤ 200ms and CLS ≤ 0.1 at the 75th percentile when field data is available.
- Inspect FCP, TTFB, TBT, Speed Index, render-blocking resources, image/font delivery, JavaScript, caching and third-party scripts.
- Do not lazy-load the actual above-the-fold LCP image unnecessarily.
- Lazy-load below-the-fold media where appropriate.
- Optimize and retest after changes.
- If 100 or another target is not achieved, report the actual score, test conditions, cause and next optimization. Never fabricate results or hide a failed target.
- Staging noindex/nofollow is not a reason to accept poor performance. SEO indexing status and PageSpeed Performance are separate concerns.

### HTML release gate

Do not mark HTML phase complete until every applicable mandatory checklist item has been tested and the release gates have passed. Any exception must be explicitly documented and approved by the owner.

---

## 13. WordPress conversion readiness

The HTML implementation must be planned for clean conversion to WordPress.

- Build reusable and logically separated page sections.
- Keep content, presentation and behavior separate.
- Use semantic markup, consistent classes and reusable components.
- Avoid fragile layout dependencies and excessive hardcoded content in JavaScript.
- Identify which sections should become WordPress template parts, blocks, fields or options.
- Maintain a page/section inventory and content model.
- Document dynamic content, repeaters, menus, forms, custom post types and integrations as requirements emerge.
- Preserve the approved HTML design and behavior during conversion unless the owner approves a change.
- Plan for WordPress security, sanitization, escaping, capability checks, nonce verification and prepared database queries where relevant.
- Do not begin conversion until the HTML version has passed its approval gate, unless the owner explicitly changes the workflow.

---

## 14. Project workflow and communication

Before substantial work:

- Review all requirements and supporting files provided by the owner.
- Identify missing information, conflicts and dependencies.
- Ask focused questions only where an answer is necessary to avoid incorrect implementation.
- Present the proposed page structure and design direction for approval when appropriate.
- Do not invent content, functionality, credentials, integrations or client requirements.
- Do not alter approved content or functionality during a design-only task.
- Do not silently change scope.

During work:

- Implement in small, verifiable stages.
- Reuse established components and conventions.
- Run relevant checks after each meaningful change.
- Keep the owner informed of completed work, blockers and decisions.
- Update Graphify and project documents as the project evolves.

At delivery:

- Provide a clear summary of what was completed.
- List tests actually run and their results.
- Include actual PageSpeed scores and test conditions.
- List known issues, exceptions and remaining work.
- Confirm the WordPress conversion handover status.
- Never claim a check passed unless it was executed and verified.

---

## 15. Initial project setup tasks

When this standard is first applied to a new HTML-to-WordPress project:

- [ ] Read this master standard.
- [ ] Read all owner-provided requirements and supporting documents.
- [ ] Copy the HTML master QA checklist into `docs/reference/`.
- [ ] Copy the field validation checklist into `docs/reference/`.
- [ ] Create or update root `CLAUDE.md` with a concise pointer to this standard and mandatory session-start steps.
- [ ] Verify Ponytail installation and persistent activation mechanism.
- [ ] Verify Graphify installation and create the initial project graph.
- [ ] Verify Impeccable and security-audit skills.
- [ ] Check shadcn/GSAP/Anime.js/Lenis availability and stack compatibility.
- [ ] Create the project folder and Sass architecture.
- [ ] Create `.gitignore` and `.env.example` before adding secrets.
- [ ] Create `docs/PROJECT_STATUS.md`, `docs/ARCHITECTURE.md`, `docs/DESIGN_DECISIONS.md` and `docs/ACCESS_AND_ENVIRONMENT.md`.
- [ ] Establish beta/staging indexing protection.
- [ ] Perform an initial security review.
- [ ] Build a requirements/page/section inventory.
- [ ] Confirm the next implementation step with the owner.

---

## 16. First instruction for the upcoming project

The owner is about to start a new website that will be developed in HTML first and converted to WordPress later. The owner will share requirements, supporting documents and a separate start prompt later.

**Do not start building the website yet.**

For now:

1. Set up and verify the persistent project standards described above.
2. Prepare the project documentation and memory/Graphify structure.
3. Review the supplied HTML and field validation checklists and preserve them as mandatory references.
4. Verify the availability and activation procedure for the required skills.
5. Wait for the owner to provide the project-specific requirements, assets and start prompt.
6. Once those are supplied, analyze them and propose the implementation plan before coding.

**Core principle:** Every project session must be able to recover the current project state, follow the same quality standards, and continue safely without depending on the previous chat. Keep secrets out of project knowledge files. Measure quality rather than claiming it.
