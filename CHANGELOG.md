# CHANGELOG

> **Status:** Placeholder.

This chapter will be fully populated from the original engineering standard while preserving all explicit rules, checklists, examples, and code samples.

## 2026-12-08 (5)

- **rules/** (new) - path-scoped Claude Code rules: `nextjs.md` (loads on `.jsx` / `.tsx` / `globals.css` / `next.config.*`) and `html-php-wordpress.md` (loads on `.php` / `.html` / `.scss` / `.sass`). **install-rules.ps1** copies them to `~/.claude/rules/`.
- **CLAUDE.md** - stack-specific responsive, slider, smooth-scroll, sticky-header and Lighthouse rules moved into `rules/`; kept a short container/breakpoint fallback. Always-loaded text cut from about 2,100 to about 1,630 tokens.

## 2026-12-08 (4)

Imported from the Website Engineering System library:

- **36-Forms-and-Email-Delivery.md** (new) - validation split, email-header safety, abuse controls, uploads, SMTP, sender identity, SPF/DKIM/DMARC, honest success feedback, logging, 18-scenario test matrix, SMTP verification procedure.
- **37-Technical-SEO-and-Indexing.md** (new) - robots vs noindex vs auth, canonicals and hostnames, sitemap, redirect map, structured data, JS rendering, beta and production indexing gate, audit checklist and reporting.
- **38-Git-and-Release-Workflow.md** (new) - branches, commits, PRs, secrets, repo and server access, environments, backup, rollback, DNS, post-deployment verification, hotfix, Claude Code rules for Git and deploys.
- **39-Launch-and-Handover.md** (new) - launch ownership and scope, go-live sequence, post-launch monitoring, documentation, handover package and checklist.
- **14-Accessibility.md** - testing strategy, assistive-technology matrix, defect reporting, never claim full WCAG compliance from a scan. **19-Browser-QA.md** - support matrix, sample widths, evidence record.
- **standards/** (new, on-demand) - 22 deep-reference library files plus `standards/INDEX.md` mapping each to its handbook owner. The cinematic video standard is not imported.
- **PROJECT-INIT-PROMPT.md** (new) - discovery-only new-project prompt. **35-AI-Tooling-and-Skills.md** project start and session start rewritten around it and Graphify. **CLAUDE.md** - Safety and scope rules.
- **README.md** - router rows updated.

## 2026-12-08 (3)

- **15-Performance.md** - `noindex` rule now has the go-live exit (user's instruction only); Core Web Vitals thresholds and the 3 s load target added. **32-HTML-Release-Gates.md** §10 and §11 now defer to it. **21-Final-QA.md**, **23-New-Project-Checklist.md** link to Chapter 32.

## 2026-12-08 (2)

- **32-HTML-Release-Gates.md** (new) - section heading component, fluid `clamp()` typography and section spacing, 75-150% zoom and device matrix, one-open accordions, no-overflow rule, the four security headers as real response headers, HTML / CSS / console / network / link validation, forms, staging indexing, measured PageSpeed and Core Web Vitals targets, smooth-scroll QA, InterSmart footer credit, CMS-conversion readiness, release-gate table and Definition of Done.
- **33-WordPress-Standards.md** (new) - HTML-to-WordPress conversion: inspect first, ACF Pro field architecture, prefill all content, editable / removable / deletable, field mapping, theme structure, three-state testing, hardening list (users endpoint, `?author=1`, `readme.html`, reCAPTCHA, SMTP), deliverables and acceptance.
- **34-WordPress-Deployment-cPanel.md** (new) - Local by Flywheel to GitHub to cPanel terminal deployment SOP (phases A-J), backup and restore, troubleshooting, security checklist. Tokens are never embedded in remote URLs.
- **35-AI-Tooling-and-Skills.md** (new) - working protocol, project start, final acceptance report, design reference sites, skills by task, Unslop design pass and its priority order.
- **WORDPRESS-QA-CHECKLIST.md** (new, on-demand) - the 24-section WordPress universal QA checklist.
- **29-NextJS-Project-Standards.md** - new *Production Gates* section (stack-neutral): routing, hydration, forms, security, SEO, content, assets, build gates, deployment readiness.
- **README.md** - router rows and chapter list updated.

## 2026-12-08

- **29-NextJS-Project-Standards.md** - new *Container & Breakpoints* section: `@theme` with `--breakpoint-*: initial` and six breakpoints (sm 640 to 3xl 1920), plus an `@utility container` (15px padding, centered, stepped `max-width`). The container is now exactly `className="container"` (no `mx-auto px-4`). Rule 12 and the Styling System bullets point to it.
- **09-Responsive-System.md** - Next.js excluded from the generic breakpoint table; points to Chapter 29.
- **CLAUDE.md** - now the single canonical global rule file; `~/.claude/CLAUDE.md` only imports it. Chapters load on demand instead of all 35 at start. Added precedence, `noindex` go-live exit, reduced-motion requirement for smooth scroll, Lighthouse tie-breaker. Generic slider rule, spacing pointer. Dropped the duplicated reference CSS.
- **README.md** - now the chapter router (task to chapters) and is imported by CLAUDE.md.

## 2026-12-07

- **29-NextJS-Project-Standards.md**, **CLAUDE.md** - Next.js container rule changed: use only the `container` class defined in the project's `globals.css`; custom container widths (`max-w-[…]`, extra container classes) are forbidden.

## 2026-11-02

- **31-Global-Build-Rules.md** (new) - 13 global build rules: automated overlap detector in QA, flipped Figma images, laptop-fit up to 1200px, scroll animations, dropdown menu, video + image hero slider, sticky header on scroll-up only, statistics counters, favicon check, button / link hover, Figma image crops, `app.min.css` / `pages.min.css` output and keyframe animation on small curved objects (last two HTML / Laravel only).
- **16-Header-Standards.md** - sticky header now shows only when scrolling up (`is-hidden` / `is-stuck`, rAF-batched scroll listener) instead of the IntersectionObserver version.
- **FRONTEND-QA-TEST.md** - overlap detector now mandatory at every ~40px width and covers buttons.

## 2026-10-31

- **09-Responsive-System.md** — added the mandatory *Figma Fidelity Floor (1280px)* rule: the implementation must be visually identical to Figma from the frame's own width down to 1280px, platform-agnostically (HTML, Laravel, Next.js, or any other stack), achieved via a single proportional design-scale CSS custom property (plain CSS, not a framework feature) rather than the discrete breakpoint table. Layout reorganization/reflow is reserved for below 1280px. Mandatory Rules, Responsive Layout Principles and the Validation Checklist updated; cross-referenced from **20-Figma-Validation.md**, **29-NextJS-Project-Standards.md** (Rule 12), and **30-Laravel-Project-Standards.md**.
- **13-JavaScript-Standards.md** - *Smooth Wheel Scrolling* replaced by *Smooth Scrolling (Required)*: every Laravel and HTML / PHP project now loads the master `assets/smoothscroll.js` (added to the handbook) unchanged, with `defer`, minified in production. The custom `initSmoothScroll()` is removed.
- **16-Header-Standards.md** - added the required *Sticky Header Animation* section (`is-stuck` class via IntersectionObserver, transform/opacity/shadow only, reduced-motion safe).
- **15-Performance.md**, **FRONTEND-QA-TEST.md** - Lighthouse targets raised to 100 in all four categories; `noindex, nofollow` is kept, with the unavoidable "blocked from indexing" SEO audit as the one accepted failure. **23-New-Project-Checklist.md** updated.

## 2026-10-29

- **29-NextJS-Project-Standards.md** — added Mandatory Setup Rule 12, *Stepped Figma scale for the large tiers*: 3xl (≥1920) uses exact Figma values; 2xl / xl / lg use fixed ratios (0.85 / 0.72 / 0.6) via a single `--u` custom property driving `--spacing` and design-scale type tokens, capped by `100svh/1080` below 3xl; no growth above 1920; container left unscaled; below lg stays mobile. Mandatory Rules and Validation Checklist updated.

## 2026-10-24

- **29-NextJS-Project-Standards.md** — added the mandatory *Mandatory Next.js Setup Rules* section (11 rules): shared `heading.jsx` and `button.jsx` (premium hover) sized for 3xl/2xl/xl/lg/sm/base; page-local `local_data` with one object per section and arrays inside it (no data folder); wrapper-div sizing for small icons; lowercase component file names; Tailwind scale values instead of px, responsive; font variables named after the font; `--basecolor`, `--basecolor2`, … global colours; `.typography` class for editor content; a single flat `public/images/` folder; optional chaining everywhere. Structure tree, examples, Mandatory Rules and Validation Checklist updated to match.

## 2026-10-21

- **13-JavaScript-Standards.md** — added the required *Smooth Wheel Scrolling* section: a dependency-free `initSmoothScroll()` (trimmed from SmoothScroll.js, ≈80 lines) that every HTML / PHP build adds to `assets/js/app.js`. Eases mouse-wheel notches only; trackpads, touch, Firefox, ctrl-zoom, reduced motion and keyboard scrolling stay native; respects locked pages and nested scroll areas. Includes rules, drop-in code and a verification recipe; matching item added to the chapter's Validation Checklist and to **23-New-Project-Checklist.md**.

## 2026-10-10

- Added **FRONTEND-QA-TEST.md** — on-demand Senior QA audit workflow (code review, robots/indexing, performance, console, HTML validation, security, WCAG 2.2 accessibility, responsive, visual, functional, SEO, cross-browser), with execution phases, severity levels, the `FRONTEND-QA-REPORT.md` deliverable and Definition of Done. Triggered when the user says "run QA test"; registered in CLAUDE.md under *QA TESTING*.

- **29-NextJS-Project-Standards.md** — added the mandatory *Client Boundaries & shadcn Primitives* section, plus matching Mandatory Rules, Validation Checklist items, Known Pitfalls and Common Mistakes: (1) selects, modals/dialogs, drawers and accordions MUST use shadcn/ui, including how to add shadcn to an existing project without breaking its tokens (map the shadcn colour tokens, import `tw-animate-css`, set surfaces explicitly); (2) `"use client"` MUST NOT be placed on section components — only the interactive leaf (slider, toggle, filter) becomes a client component.

## 2026-10-08

- Added **30-Laravel-Project-Standards.md** — mandatory standard for Laravel + Blade (server-rendered, SASS-compiled, no SPA framework) projects. Extracted from hands-on delivery work building multiple Blade pages and reusable Blade components on a live Laravel project. Covers project structure (routes/controllers/views/components/compiled assets), the controller→view page pattern, Blade component conventions (`@props`, `$attributes->merge`, suffixed classes for repeated slider instances), how the existing Chapter 08 SASS architecture maps onto a Laravel asset pipeline, the Figma-to-code and PDF-design-comparison workflows, the browser-based verification workflow, and a table of known pitfall patterns with fixes — most importantly the "Golden Rule" that a Blade component's CSS must move into `3-modules/` in the same change that extracts its markup, or the component silently breaks on every other page that reuses it.

## 2026-09-28

- Added **29-NextJS-Project-Standards.md** — mandatory standard for Next.js App Router / Tailwind v4 / headless-primitive-based projects. Extracted from hands-on delivery work (Figma → production pages, modals, multi-step forms) on a live Next.js 16 project. Covers project structure, the page/data pattern, the Tailwind v4 `@theme inline` styling system, component conventions, the Figma-to-code workflow (including how to handle duplicated/mislabeled Figma frames), adding new shared UI primitives without duplicating an existing headless library, multi-step form conventions, the browser-based verification workflow, and a table of known pitfall patterns with fixes.
