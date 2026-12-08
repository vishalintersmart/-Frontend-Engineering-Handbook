# Frontend Engineering Handbook

Master index and chapter router. `CLAUDE.md` imports this file, so keep it short.

## Load on demand

Read only the chapters the task touches. Never bulk-read the handbook.

| Task | Chapters |
|------|----------|
| New project / setup | 01, 02, 04, 23 |
| Figma implementation / validation | 03, 20 |
| PHP / CMS | 05, 12 |
| HTML / CSS / SASS / tokens | 06, 07, 08, 09, 10 |
| Components, header, navigation, sliders | 11, 16, 17, 18 |
| JavaScript | 13 |
| Accessibility / performance | 14, 15 |
| Page / section build rules (animations, hover, favicon, images) | 31 |
| Browser QA / final QA / delivery | 19, 21, 22 |
| HTML release gates (zoom, security headers, validators, perf targets, definition of done) | 32 |
| WordPress theme / HTML-to-WordPress / ACF | 12, 33 |
| WordPress QA | WORDPRESS-QA-CHECKLIST.md (only when asked) |
| WordPress deployment (Local, GitHub, cPanel) | 34 |
| Skills, design references, working protocol, acceptance report | 35 |
| Forms, validation, SMTP, email delivery | 36 |
| Technical SEO, indexing, redirects, sitemap, schema | 37 (noindex rule: 15) |
| Git, PRs, secrets, backups, rollback, DNS, hotfix | 38 |
| Launch, post-launch monitoring, documentation, handover | 39 |
| Starting a new project (discovery prompt) | PROJECT-INIT-PROMPT.md |
| Editing rules that auto-load by file type | rules/ (then run install-rules.ps1) |
| Deep detail beyond the chapters (backend, integrations, CPT, WooCommerce, incidents) | standards/INDEX.md, then one library file |
| Next.js project | 29 (container and breakpoints: heading *Container & Breakpoints*) |
| Laravel project | 30 |
| Pitfalls, patterns, decisions | 24, 25, 26, 27, 28 |
| "run QA test" | FRONTEND-QA-TEST.md (only when asked) |
| What changed recently | CHANGELOG.md (only when asked) |

Large chapters (03, 29, 30, FRONTEND-QA-TEST): search for the heading you need and read that section, not the whole file.

## Chapters

01 Introduction · 02 Core Workflow · 03 Figma Standards · 04 Project Architecture · 05 PHP Architecture · 06 HTML Standards · 07 CSS Standards · 08 SASS Architecture · 09 Responsive System · 10 Design Tokens · 11 Components · 12 CMS Development · 13 JavaScript Standards · 14 Accessibility · 15 Performance · 16 Header Standards · 17 Navigation · 18 Slider Standards · 19 Browser QA · 20 Figma Validation · 21 Final QA · 22 Delivery · 23 New Project Checklist · 24 AI Development Rules · 25 Common Mistakes · 26 Best Practices · 27 Reference Implementations · 28 Engineering Decisions · 29 Next.js Project Standards · 30 Laravel Project Standards · 31 Global Build Rules · 32 HTML Release Gates · 33 WordPress Standards · 34 WordPress Deployment (cPanel) · 35 AI Tooling and Skills · 36 Forms and Email Delivery · 37 Technical SEO and Indexing · 38 Git and Release Workflow · 39 Launch and Handover

Files are `NN-Title-Case.md` in this folder.
