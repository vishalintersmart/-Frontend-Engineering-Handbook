# 33 – WordPress Standards

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every HTML-to-WordPress conversion and custom WordPress theme.
>
> **Related Chapters:** 12 CMS Development, 32 HTML Release Gates, 34 WordPress Deployment. Full QA list: `WORDPRESS-QA-CHECKLIST.md` (load only when running WordPress QA).

This is a conversion, not a redesign. Preserve the approved HTML design, layout, animation, spacing, typography, colours, interaction and responsive behaviour. Fix only genuine bugs.

---

# 1. Inspect first, plan second

Before writing code, inspect the whole HTML project and build an inventory: pages, sections, editable text, images, icons, buttons, links, repeaters, forms, theme settings, animations, libraries, fonts, videos, data files. Do not assume the homepage holds all content.

Produce, and get approval for, the implementation plan and the **ACF field mapping** before implementing.

# 2. ACF Pro

- Use **ACF Pro** with structured fields. Do not install ACF Free as a substitute.
- Do not use the Classic Editor or Gutenberg as the primary content editor. Do not use one generic WYSIWYG for the whole site. Do not hardcode content that should be editable.
- Use the right field type: text, textarea, image, gallery, link, URL, email, number, true/false, select, radio, checkbox, repeater, flexible content, group, clone, relationship. WYSIWYG only for genuine rich text.
- Plain headings, subtitles, labels, button text and URLs get dedicated fields, not WYSIWYG.
- Hierarchy: Theme Settings (logo, favicon, header, footer, social, contact, SEO defaults) → Homepage (one group per section) → Inner pages → Reusable components (button, image, card, FAQ, testimonial, gallery, CTA, contact). No duplicate field structures.
- The ACF Pro ZIP location is machine-specific. Ask the user for it; never hardcode it in the theme.

# 3. Prefill everything

The first install must show the same content as the approved HTML. Migrate every text, heading, label, button, nav label, footer text, card, FAQ, testimonial, form label and placeholder, plus every image (logo, favicon, hero, banner, card, background, gallery, icons) and every link (internal, anchor, external, mailto, tel, social, CTA). Never ship an empty theme that needs re-entry.

# 4. Editable, removable, deletable

For every field verify: exists, prefilled, editable, clearable, saveable, deletable, reflected on the frontend, and no stale default appears after clearing. No hardcoded HTML overrides a field.

- **Images:** replaceable, removable, deletable. A missing image never renders broken: use an approved fallback only if required, otherwise hide the area. Never silently restore the old image.
- **Repeaters:** add, edit, reorder, delete, empty, one item, many items.
- **Buttons:** edit label and URL, set target, clear label, clear URL, check empty behaviour. No button points to an unintended page.

# 5. Field mapping document

One table: HTML element → ACF field → editable. Verify: no editable text missing from the backend, no disconnected field, no wrong mapping, no duplicate field, no hidden hardcoded override, no field without a purpose, no editable element without a field.

# 6. Theme structure and code

```text
style.css  functions.php  front-page.php  page.php  single.php  archive.php  404.php
header.php  footer.php  template-parts/  inc/  assets/{css,js,images}/  acf-json/  screenshot.png
```

Adapt to the project. Required:

- `wp_head()`, `wp_footer()`, `wp_enqueue_style()`, `wp_enqueue_script()`; WordPress menus and image functions.
- Escape all output, sanitize all input, use nonces for protected actions, safe DB queries.
- No hardcoded absolute URLs or filesystem paths. No unnecessary inline CSS/JS. No duplicate CSS/JS. No unnecessary plugins.
- A custom theme, not a modified commercial theme (unless instructed).

# 7. Design parity and responsive

Verify against the HTML: header, logo, nav, hero, typography, fonts, colours, spacing, borders, radius, shadows, cards, images, icons, buttons, hover, animation, scroll effects, sticky elements, footer, all inner pages. Keep GSAP / ScrollTrigger / Swiper behaviour where possible, with no layout jump, overlap, mobile break or accessibility problem.

Test desktop wide and standard, laptop, tablet portrait and landscape, mobile portrait and landscape, Android Chrome, iOS Safari, Chrome, Edge, Firefox, Safari. No horizontal scroll, clipping, overlap, broken grid, card, nav, footer, form, dropdown or image ratio. No hover-only interaction on touch. Check the iOS viewport and the light/dark theme where it exists.

# 8. Forms, navigation, admin

- **Forms:** correct fields, labels, placeholders, required rules, validation, success and failure state, email notification, entry handling, spam protection. Test empty, spaces only, missing required, invalid and valid email and phone, long text, double submit.
- **Navigation:** WordPress menus, correct active states, no 404 targets, no duplicate or unwanted items, URLs editable where content needs it.
- **Admin cleanup:** hide unused post types, taxonomies, menus, dashboard widgets, demo content, duplicate options. Keep WordPress core working. Field groups clearly named, ordered, grouped by page or component, with no unused fields.

# 9. Three-state testing

Never test only with the prefilled content.

1. **Normal:** everything filled; matches the approved HTML.
2. **Empty:** optional fields, images, links, repeaters cleared; no broken image, stale default, broken layout, PHP warning or JS error.
3. **Stress:** very long and very short text, many repeater items, many gallery images, missing images and links, invalid form data, mobile widths, light and dark theme, repeated clicks.

# 10. WordPress hardening and launch list

- Block `wp-json/wp/v2/users` and `?author=1` (no public user enumeration). Verify user details are not public via JSON.
- Remove `readme.html` and `license.txt`. Disable directory listing. Protect debug logs, backups, `.git` and dev folders.
- Disable public access to the API and to unneeded folders for non-authenticated users.
- Verify `robots.txt`, XML sitemap, Google crawl enabled (at launch), Yoast SEO enabled, favicon, URL case sensitivity, console errors, HTML validation, page speed.
- reCAPTCHA enabled and loading (`typeof grecaptcha` is not `undefined`). SMTP configured. Change recipient emails to the client's before handover.
- Security headers (Chapter 32 §7), HTTPS, updated core/theme/plugins, strong admin passwords, least-privilege users, no secrets in frontend code or repos.
- Debug mode off in production. No PHP notices visible. No sample posts, pages, users, menus or media.

# 11. Deliverables

Theme, ACF field groups (acf-json), prefilled content and images, template files, CSS/JS, working forms, SEO and security configuration, 404 page, ACF field mapping document, list of remaining hardcoded content and why, list of features not implemented, QA checklist with PASS / FAIL / N/A, remaining defects, theme install and activation steps, content-management instructions for the client.

# 12. Acceptance

Complete only when: matches the approved HTML; all content and images prefilled and editable; backend organized; frontend reflects backend changes; forms, validation, navigation, responsive work; SEO, performance, security, accessibility reviewed; no critical bug, broken link or image, stale default, unneeded field or admin menu, or console/PHP error; `WORDPRESS-QA-CHECKLIST.md` completed.

# 13. Post-redesign design pass

When a design-refinement tool (for example Unslop) is used on a WordPress site: preserve ACF/SCF fields, dynamic PHP templates, responsive images and admin-editable content; review the Git diff; run full regression before deployment. See Chapter 35.
