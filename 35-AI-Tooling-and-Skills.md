# 35 – AI Tooling, Skills and Working Protocol

> **Status:** Engineering Operating Standard
>
> **Applies To:** Every AI-assisted project.
>
> **Related Chapters:** 24 AI Development Rules, 32 HTML Release Gates, 33 WordPress Standards.

Skills and references help build faster. They never override approved designs, the handbook or the project's architecture.

---

# 1. Working protocol

- Inspect the repository and requirements before changing files. Read a file before editing it.
- Present a plan before major or architectural changes, and wait for approval when a gate is requested. Work in small, reviewable steps.
- Prefer targeted patches over full rewrites. Preserve user changes. Ask before deleting files, changing major dependencies, changing architecture or widening scope.
- Never invent requirements, content, assets, test results or performance scores. Never claim a test, build, form, API or integration works unless it was run and passed.
- Never hide a failure by disabling lint, type checks or validation.
- State blockers with the exact decision or input needed. Keep checklist statuses (PASS / FAIL / BLOCKED / N/A) current. N/A needs a short reason.
- Do not mark browser QA complete if a browser was not actually used.
- Keep project-specific architecture, decisions, progress and pending tasks in that project's `CLAUDE.md` (and Graphify graph if configured). Keep reusable rules here, in the handbook.
- Never store passwords, API keys or tokens in Markdown, a graph, or a prompt.

# 2. Project start

1. Open the project folder and start Claude Code.
2. Run `PROJECT-INIT-PROMPT.md`. It is discovery only: no edits, installs, migrations or deploys until you authorize them.
3. Discovery report (facts, assumptions and unknowns labelled): purpose and site type, stack and dependencies (verified from files), structure, pages and components, CMS/theme/plugin architecture, database/API/integrations, design system, verified build/test/lint/deploy commands, risks and missing docs, standards selected and why, Graphify status.
4. Pick the matching chapters from the README router. Load only those.
5. Review the report and plan. Approve before implementation.
6. Check `/memory` to confirm the global `CLAUDE.md` loaded.

**Every new session on an existing project:** read the project `CLAUDE.md`, read the installed Graphify instructions, query the graph for the area you will touch, confirm the current code state, then continue from verified facts. Do not reload large duplicated memory files. Do not invent Graphify commands or assume a graph exists. If Graphify is unavailable, say so and use the project docs.

Update the project graph and notes when architecture decisions, templates, content types, plugins, integrations, migrations, deployment, verified fixes or outstanding issues change. Never put secrets or sensitive personal data in it.

Each project's `CLAUDE.md` holds only its stack, architecture, project-specific rules, key directories and commands, completed work, pending tasks and decisions. Do not copy handbook chapters into it.

# 3. Final acceptance report

Every phase ends with: completed routes/features, files created or changed, checklist totals (PASS / FAIL / BLOCKED / N/A), the exact commands run (lint, type check, tests, production build) and their results, responsive viewports and zoom levels actually tested, accessibility checks and gaps, console / network / hydration results, performance numbers only if measured (with URL, environment, date), known issues and deferred work, evidence (screenshots), and a verdict: **READY**, **READY WITH KNOWN ISSUES** or **NOT READY**.

# 4. Design references

Before designing, look up real references and base the layout on them; copy the pattern, not the pixels.

| Need | Source |
|------|--------|
| Any site's style, palette, type, spacing, UX flows | Refero (`styles.refero.design`) |
| Headers / navbars | navbar.gallery |
| Hero sections | Supahero |
| CTA blocks | CTA.gallery |
| Footers | Footer gallery |
| 3D icons | 3dicons |
| Scroll-driven sites | Scrolltide |

Example prompt: "Build a landing page for [X]. Use Refero for 3 hero and pricing references first."

# 5. Recommended skills by task

Install only what a project needs. Skills overlap, so pick one per job.

| Task | Skills |
|------|--------|
| Design direction and polish | `frontend-design`, `impeccable`, `ui-ux-pro-max`, `design-taste-frontend` |
| Remove generic AI look | `avoid-ai-design`, `unslop` (see §6) |
| Design review | `design-review`, `web-design-guidelines` |
| Figma to code | `figma-to-html`, `figma-to-html-premium` (Figma MCP) |
| HTML / CSS / JS | `frontend-development`, `frontend-development-checklist` |
| React / Next.js | `react-nextjs-development`, `vercel-react-best-practices`, `vercel-composition-patterns` |
| WordPress / ACF | `wordpress-development` |
| Laravel | `laravel-specialist` |
| Motion | `motion`, `gsap-core`, `gsap-timeline`, `gsap-scrolltrigger`, `gsap-performance` (`gsap-react` for Next.js) |
| Browser testing | `webapp-testing`, `playwright-cli`, `claude-in-chrome`, `responsive-design-tester`, `qa-expert` |
| Security | `security-review`, `security-audit`, `owasp-security` |
| Code review / quality | `code-review`, `simplify`, `code-reviewer`, `ponytail` family |
| Git / PR | `ship-local` (`/ship`), `caveman-commit` |
| Library docs | `context7-mcp` |
| Codebase knowledge | `graphify` |
| Deployment | `deploy-to-vercel`, `vercel-cli-with-tokens` (Next.js on Vercel) |
| Database | `database-design`; PlanetScale skills only for PlanetScale projects |
| Docs / files | `docs`, `docx`, `pptx`, `xlsx`, `pdf` |

Find and install: `npx skills find`, `npx skills add <owner/repo> --skill <name> -a claude-code`.

Known overlaps (choose one): design (`frontend-design`, `design-taste-frontend`, `high-end-visual-design`, `impeccable`, `ui-ux-pro-max`, `ui-ux-design`); design review (`design-review`, `web-design-guidelines`, `avoid-ai-design`); security (eight skills; use `security-review` for diffs and `security-audit` for whole codebases).

Review standards to put in a project's `CLAUDE.md` when code review is automated: flag functions over 30 lines, logic duplicated more than twice, untyped (`any`) code in TypeScript projects, components with too many loose props, async calls with no error handling. Run `/simplify` before presenting code.

# 6. Design-refinement pass (Unslop)

Use after the first build is complete, never in place of QA.

1. **Build** the site to the handbook first.
2. **Audit:** `/unslop Audit the entire homepage. Identify design weaknesses and AI-generated visual patterns. Propose a distinctive design direction before making any modifications.`
3. **Approve** the direction.
4. **Implement** carefully. Keep content, functionality, responsive behaviour and architecture.
5. **Refine:** typography, section spacing, image proportions, buttons and forms, navigation, mobile, consistency.
6. **Regression:** links, forms and validation, navigation, responsive layouts, interactive components, console errors, broken images, existing functionality. The redesign is not done until existing functionality is verified.

Rules: review the audit before approving big changes. No changes to application logic. Keep all content unless told otherwise. Do not strip gradients, glass or rounded cards blindly. Review the Git diff after every pass. Do not redesign a site that is already well designed.

Priority when sources conflict: (1) project requirements and client-approved design, (2) handbook, (3) project `CLAUDE.md`, (4) Unslop recommendations, (5) QA results. Approved design wins over Unslop.

For WordPress, tell it to preserve dynamic PHP templates, ACF/SCF fields and responsive images. For Next.js, no unnecessary component rewrites. For live-site audits it needs Playwright (`npm install -D playwright`, `npx playwright install chromium`).

# 7. Graphify

Use Graphify to give Claude persistent project understanding: analyse the project, build the knowledge graph, and query it before answering architecture questions. Record project status, partial work and decisions there. Never put secrets in it.
