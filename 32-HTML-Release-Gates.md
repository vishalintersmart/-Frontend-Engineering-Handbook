# 32 – HTML Release Gates

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every HTML / PHP / Laravel build before it is called complete. Next.js projects use the same gates where they are not framework-specific.
>
> **Related Chapters:** 06, 09, 14, 15, 16, 17, 19, 21, 31. Adds only what those chapters do not already require.

Every gate is checked and recorded as PASS / FAIL / N/A / BLOCKED. Never report a score, a header or a browser check that was not actually measured.

---

# 1. Section heading component

- Every section title uses one reusable wrapper, not a bare `h2`/`h3`:

```html
<div class="section-heading">
  <span class="section-heading__eyebrow">Beyond the Ocean</span>
  <h2 class="section-heading__title">Who We Are</h2>
</div>
```

- HTML decides meaning (heading level follows content hierarchy). CSS decides appearance. Styling must survive `h2` becoming `h3`.
- Never pick a heading tag for its default browser look.

# 2. Section height and spacing

- No fixed `height` on content-heavy sections. No `min-height: 100vh` unless the section is truly full-screen. No needless `max-height`.
- Sections grow with content. Vertical padding is fluid: `padding-block: clamp(3rem, 6vw, 7rem)` as a starting point, tuned to the design. This is the same scale as the project's spacing tokens (Chapter 10).
- No unexplained gap above or below any section, at any zoom level.

# 3. Fluid typography

- Use `clamp(min, preferred, max)` for headings, paragraphs, nav, buttons and labels, e.g. `clamp(2rem, 1.2rem + 2.5vw, 4rem)`. Tune to the design.
- `vw` only inside a bounded `clamp()`. Keep a readable minimum on small phones and a sensible maximum on wide screens.
- Keep `line-height` and `letter-spacing` readable as size changes. Keep media queries only for real layout changes, not to repeat what `clamp()` already does.
- Does not replace the Figma Fidelity Floor (Chapter 09): the design must still match Figma down to 1280px.

# 4. Zoom and device matrix

Test every page at browser zoom **75%, 80%, 90%, 100%, 110%, 125%, 150%**. Look for: large top/bottom gaps, over-tall sections, content pushed away from headings, images creating whitespace, clipping, overlap, horizontal scroll, nav failures, wrong hero height, broken animations, vanishing content.

Test devices: large desktop, desktop, small laptop, tablet landscape, tablet portrait, large mobile, small mobile, plus intermediate widths. Do not test only at the breakpoint edges.

- **Large desktop:** no huge empty areas, no over-tall sections, hero stays proportional.
- **Small laptop:** no horizontal lines or clipping from broken widths, cards stay inside containers, hero and forms usable, footer intact.

# 5. Accordions / FAQs

- Opening one closes the previously open one. Only one open at a time unless the approved design says otherwise.
- Smooth open/close, no fixed heights, no clipped content, keyboard operable, visible active state, works on mobile and after resize.

# 6. No horizontal overflow

Zero unintended horizontal scroll anywhere. Check oversized images, long text and URLs, absolutely positioned or animated elements, mobile-nav overflow, cards, forms.

# 7. Security headers

All four must be real HTTP **response headers** (not `<meta>` tags), verified on the staging or production response with a header scanner or the network panel:

1. `Content-Security-Policy`
2. `Strict-Transport-Security`
3. `X-Content-Type-Options: nosniff`
4. `X-Frame-Options`

Also: HTTPS everywhere, no mixed content, no insecure HTTP resources, no server/version exposure, no debug output, secure external resource loading.

# 8. Validation

- **HTML validator:** 0 errors (no invalid nesting, duplicate IDs, missing required attributes, invalid ARIA, unclosed tags). Review warnings.
- **CSS:** no invalid rules, duplicate rules, needless overrides or excess specificity, broken media queries, fixed heights that clip, excess `!important`, duplicated component styles.
- **Console:** 0 errors. Review warnings. Cover JS exceptions, failed imports and API requests, missing files, broken images, failed fonts, CORS, mixed content, failed third-party scripts, unhandled promises.
- **Network:** no 404 / 500, no failed JS/CSS, no missing fonts or images, no blocked critical resources.
- **Links:** nav, footer, CTA, buttons, social, internal, external, breadcrumbs, logo, mobile nav. No unintended broken link. No `href="#"` placeholders unless approved.

# 9. Forms

Test required fields, email and phone validation, error and success messages, submit button, loading state, duplicate-submit prevention, mobile usability, keyboard use, reset, backend/API response, spam protection.

# 10. Staging and indexing

- Owner of the `noindex` rule and the go-live exit: Chapter 15 (*Keep noindex, nofollow*). This section adds only the checks below.
- Staging and beta: `<meta name="robots" content="noindex, nofollow, noarchive">` and `robots.txt` with `User-agent: *` / `Disallow: /`. Verify the staging site is not indexed. `robots.txt` alone does not remove already-known URLs.
- At go-live (user's instruction only): review `robots.txt`, canonical URLs, sitemap and production metadata. Never leave production blocked.

# 11. Performance (measured, not guessed)

Techniques, Lighthouse targets and Core Web Vitals thresholds live in Chapter 15. This section adds the verification rules:

- Run PageSpeed Insights on **mobile and desktop**. Record the real result, URL and date.
- Test page load (under 3 s) on mobile conditions, not only on a fast local machine.
- Also inspect FCP, TTFB, TBT and Speed Index.
- If a target fails: report the measured result, the cause and what was tried. Never claim a score that failed.
- No library loaded twice.

# 12. Browser compatibility

Chrome, Edge, Firefox, Safari where applicable. Check layout, fonts, animation, nav, forms, accordions, responsive behaviour, JS.

# 13. Smooth-scroll QA

Applies to the project's smooth-scroll script (`smoothscroll.js` per Chapter 13; if a project uses Lenis, the same checks apply).

- Mouse wheel eases, trackpad, keyboard (arrows, Page Up/Down, Home, End) and touch all work.
- Anchor links and back-to-top land correctly. Sticky header, dropdowns, accordions and scroll animations still work.
- No scroll lock, no trapped scroll, no layout shift, no overflow, no console errors.
- Respects `prefers-reduced-motion`. Native scrolling still works if the script fails to load.
- Loaded once. If paired with GSAP ScrollTrigger, keep their update loops synchronized.

# 14. Footer credit

The InterSmart footer credit uses the approved SVG (`footerintersmart-logo.svg`) and the text **Designed and Developed by InterSmart**. Never recreate or substitute the logo.

# 15. CMS-conversion readiness

The HTML must convert cleanly later: reusable buttons, cards, headings and containers; logical sections; clear class names; minimal duplicated markup; no inline styles; no hardcoded content inside JavaScript; no layout that depends on fragile absolute positioning.

# 16. Final visual and responsive QA

Compare against the approved design: layout, section order, typography, colours, spacing, images, icons, buttons, cards, borders, shadows, radius, hover/active states, animation, responsive behaviour. Then run the responsive pass at desktop, large desktop, small laptop, tablet, mobile and zoom 75–150%.

---

# Mandatory release gates

| Gate | Requirement |
|------|-------------|
| HTML validator | 0 errors |
| Console | 0 errors |
| Broken resources | 0 critical failures |
| Horizontal overflow | 0 unintended |
| Security headers | All 4 present |
| PageSpeed mobile / desktop | 100 Performance target, measured |
| Page load | Under 3 s, measured |
| Core Web Vitals | LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 |
| Responsive: large desktop, desktop, small laptop, tablet, mobile | Pass |
| Browser zoom | 75–150% checked |
| Section gaps | No abnormal top/bottom gaps |
| Accordion | One open at a time |
| Images | Correct proportions |
| Forms, navigation, accessibility, security | Pass |
| Staging robots | Indexing disabled |
| Production robots | Reviewed before launch |
| Footer credit | Approved InterSmart SVG |
| CMS readiness | Pass |
| Visual QA | Pass |

# Definition of Done

Complete only when: design approved, semantic HTML, reusable components, responsive from desktop to mobile, 75–150% zoom checked, no abnormal gaps, no horizontal overflow, accordions correct, HTML 0 errors, console 0 errors, 4 security headers present, staging not indexable, PageSpeed target met or honestly reported, media optimized, accessibility basics pass, no broken resources or links, approved footer credit, and code clean enough to hand over for WordPress/CMS conversion.

The HTML project is a maintainable frontend system, not a set of pages that merely look right.
