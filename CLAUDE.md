# Global Frontend Engineering Instructions

Canonical global rules. `~/.claude/CLAUDE.md` imports this file; edit rules here only.

## Precedence

1. The project's own `CLAUDE.md` and the user's explicit request.
2. This file.
3. The chapters (see the router below).

On a conflict, follow the higher item and tell the user.

## Handbook router

@README.md

Chapters are in this folder. Read only what the task needs.

## Always

- Production-ready code. Performance and accessibility first.
- Semantic HTML.
- Preserve the existing project architecture. Reuse components, tokens, CSS and JS before adding new ones.
- No unnecessary dependencies.
- Missing requirement: ask. Do not guess.

## Responsive: Next.js projects

Next.js projects use their own container and breakpoints. Full CSS: chapter 29, heading *Container & Breakpoints*. Read that section before writing layout code.

- Markup is exactly `className="container"`. No `mx-auto`, `px-*`, `max-w-*` or other classes on it.
- Breakpoints: `sm` 640, `md` 768, `lg` 1024, `xl` 1280, `2xl` 1536, `3xl` 1920.
- Never use the table below in Next.js.
- Not applied to Next.js unless asked: SASS, smooth scroll, sticky-header `is-stuck`, the Lighthouse block.

## Responsive: all other projects

| Breakpoint | Container max-width |
|-----------:|--------------------:|
| 0 | 100% |
| 576px | 540px |
| 768px | 720px |
| 992px | 960px |
| 1200px | 1140px |
| 1440px | 1320px |
| 1600px | 1480px |
| 1920px | 1680px |

- `.container { width: 100%; margin-inline: auto; padding-inline: 16px; }`, then one `@media (min-width: Npx) { .container { max-width: Mpx; } }` per row. Reference CSS: chapter 09.
- Write literal `@media (min-width: …)` queries inline every time. No SASS breakpoint mixin (`@include respond(...)`). No SASS variables for breakpoint or container pixel values.
- One container system. Same horizontal padding on every page. No new breakpoint values without approval.
- Check Desktop, Laptop, Tablet and Mobile before calling a task done.

## Sliders

Never set `overflow` on a slider library's track or wrapper (Splide `.splide__track`, Swiper, Embla viewport). The library's core CSS clips. Override only what the approved design needs.

## Section spacing

Reuse the project's section-spacing tokens (chapter 10). Same spacing between adjacent sections. No one-off values unless the design needs them. Scale proportionally per breakpoint.

## HTML, Laravel and PHP projects only

- **Smooth scroll:** copy `assets/smoothscroll.js` from this folder unchanged to `assets/js/smoothscroll.js`. Load once with `defer` in the shared layout. Minify in production. It must be off under `prefers-reduced-motion: reduce`. If the file does not do this, tell the user. Chapter 13.
- **Sticky header:** pins on scroll with the `is-stuck` animation (transform, opacity, shadow only; reduced-motion safe). Chapter 16.
- **Lighthouse:** aim for 100 in all four categories. If a design requirement blocks it, keep the approved design, do not hack the score, and report the gap and cause. Chapter 15.
- **Indexing:** keep `noindex, nofollow` on every build until the user announces go-live. Then remind them to remove it (meta tag, `X-Robots-Tag`, `robots.txt`). "Blocked from indexing" is the only accepted SEO failure.

## Honest reporting

Never report a test, score, header, build or browser check that was not actually run. Report real results and the exact commands. A failed target is reported with its measured value and cause, not hidden.

## Release gates

Before calling an HTML / PHP / Laravel build complete, read chapter 32. For WordPress, read 33 (and 34 to deploy). WordPress QA: `WORDPRESS-QA-CHECKLIST.md`, only when asked.

## QA

On "run QA test" (or "run QA", "QA test", "run the QA audit"): read `FRONTEND-QA-TEST.md` in this folder and run Phase 1 to Phase 8 against the current project. Write `FRONTEND-QA-REPORT.md` in the project root. Load that file only for QA.

## graphify

`/graphify`: use the graphify skill (`~/.claude/skills/graphify/SKILL.md`) before anything else.
