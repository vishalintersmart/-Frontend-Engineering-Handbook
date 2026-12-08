---
paths:
  - "**/*.php"
  - "**/*.html"
  - "**/*.scss"
  - "**/*.sass"
---

# HTML / PHP / Laravel / WordPress rules (loads only when those files are touched)

## Responsive and container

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
- Write literal `@media (min-width: …)` inline every time. No SASS breakpoint mixin (`@include respond(...)`). No SASS variables for breakpoint or container pixel values.
- One container system. Same horizontal padding on every page. No new breakpoint values without approval.
- Check Desktop, Laptop, Tablet, Mobile before calling a task done.

## Sliders

Never set `overflow` on a slider library's track or wrapper (Splide `.splide__track`, Swiper). The library's core CSS clips. Override only what the approved design needs.

## Smooth scroll, sticky header, Lighthouse, indexing

- **Smooth scroll:** copy `assets/smoothscroll.js` from the handbook unchanged to `assets/js/smoothscroll.js`, load once with `defer`, minify in production. Off under `prefers-reduced-motion: reduce`; if the file does not do that, tell the user. Chapter 13.
- **Sticky header:** pins on scroll with the `is-stuck` animation (transform, opacity, shadow only; reduced-motion safe). Chapter 16.
- **Lighthouse:** aim for 100 in all four categories. If the design blocks it, keep the design, do not hack the score, report the gap and cause. Chapter 15.
- **Indexing:** keep `noindex, nofollow` on every build until the user announces go-live, then remind them to remove it (meta tag, `X-Robots-Tag`, `robots.txt`). Chapters 15 and 37.
- Before calling a build complete read chapter 32. WordPress: chapter 33 (deploy: 34). Forms and email: chapter 36.
