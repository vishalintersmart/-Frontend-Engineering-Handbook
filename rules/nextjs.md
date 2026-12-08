---
paths:
  - "**/*.jsx"
  - "**/*.tsx"
  - "**/globals.css"
  - "**/next.config.*"
---

# Next.js rules (loads only when Next/React files are touched)

Full CSS and context: handbook chapter 29, heading *Container & Breakpoints*. Read that section before writing layout code.

- Container markup is exactly `className="container"`. No `mx-auto`, `px-*`, `max-w-*` or any other class on it. Spacing and layout go on a child wrapper.
- Breakpoints: `sm` 640, `md` 768, `lg` 1024, `xl` 1280, `2xl` 1536, `3xl` 1920. The 1400px container step is a plain media query, not a utility.
- Never use the non-Next container table. Never invent container widths.
- Tailwind v4: theme lives in `globals.css` (`@theme`), no `tailwind.config.js`. Read it before assuming any breakpoint or token.
- Not applied unless asked: SASS, `smoothscroll.js`, sticky-header `is-stuck`, the Lighthouse block.
- Sliders: Embla only. Never set `overflow` on the library's viewport beyond what its documented structure needs.
