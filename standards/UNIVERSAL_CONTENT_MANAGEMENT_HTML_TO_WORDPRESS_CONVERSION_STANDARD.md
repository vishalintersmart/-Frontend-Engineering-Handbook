# Universal HTML-to-WordPress Conversion & ACF Pro Engineering Standard

**Document type:** Mandatory project standard and implementation specification  
**Applies to:** Existing approved HTML websites converted into custom WordPress themes using ACF Pro  
**Primary roles:** Senior WordPress Theme Developer, ACF Pro Architect and QA Engineer  
**Purpose:** Convert an already-approved HTML website into a production-ready, fully editable WordPress website without redesigning it or losing existing content, assets, interactions or responsive behavior.

---

## 1. Project objective and non-negotiable rules

The task is to convert an existing HTML website into a custom WordPress theme with:

- Exact visual parity with the approved HTML design.
- Fully editable content through the WordPress admin.
- ACF Pro-powered structured content management.
- All existing HTML content prefilled in WordPress.
- All existing HTML images and relevant media migrated and prefilled.
- Ability to edit, replace, remove and delete content and images from the admin.
- Correct frontend rendering of every saved backend change.
- Responsive behavior across desktop, tablet and mobile.
- Production-quality forms, SEO, security, accessibility and performance.
- Reusable theme architecture suitable for future WordPress projects.

**This is an HTML-to-WordPress conversion, not a new design project.**

Do not redesign the website, replace the approved HTML with a generic WordPress theme, or change the approved layout, animations, spacing, typography, colors, interactions or responsive behavior unless a specific defect requires a fix or the user explicitly approves a change.

Do not silently rewrite, shorten, omit or invent source content.

---

## 2. Source project — inspect everything first

Before writing or modifying code, inspect the complete existing HTML project.

Identify and inspect:

- Every HTML file and page.
- CSS and Sass files.
- JavaScript files.
- Images and background images.
- SVG icons and illustrations.
- Fonts and font-loading rules.
- Videos and other media.
- JSON or data files.
- Animation and interaction libraries.
- Third-party libraries and embeds.
- Forms and validation behavior.
- Navigation menus and footer.
- Every page section and reusable component.
- Dynamic-looking content and repeated content.
- All buttons, links and anchor destinations.
- All image and media references.
- Desktop, tablet and mobile responsive rules.

Do not assume the homepage contains all website content. Inspect every page and asset.

Create an inventory covering:

1. Pages and source URLs.
2. Sections and section order.
3. Editable text.
4. Images and media.
5. Icons and decorative assets.
6. Buttons and links.
7. Repeated components and repeaters.
8. Forms and validation.
9. Global theme settings.
10. Animations and interactions.
11. Content relationships.
12. SEO metadata.

Do not remove source files, content or assets without a documented reason and approval where required.

---

## 3. Required discovery deliverables

Before implementation, create:

### 3.1 Page inventory

| Source page/file | Page title | Page type | Sections | Target WordPress page | Target URL | Status |
|---|---|---|---|---|---|---|

### 3.2 Asset inventory

Record original path, asset type, intended page/section, destination media item, alt text or decorative status, and migration status.

### 3.3 Interaction inventory

Record every menu, dropdown, accordion, tab, carousel, modal, form, anchor, animation, sticky element and other interactive behavior.

### 3.4 Content inventory

Identify all text, images, links, repeaters, testimonials, FAQs, service items, footer content and global content.

### 3.5 ACF field mapping

Map every editable HTML element to its corresponding ACF field before declaring the conversion complete.

Do not start bulk conversion until the source structure and content have been understood.

---

## 4. ACF Pro requirement

Use ACF Pro for the structured content management system.

If ACF Pro is not already installed, use the project-approved local package when available. The example local package reference supplied for one environment is:

`D:\abhiram\advanced-custom-fields-pro-main.zip`

This path is environment-specific. Inspect the current machine and project before relying on it.

Rules:

- Do not substitute ACF Free for ACF Pro.
- Do not use Classic Editor as the primary editing interface for the custom website content.
- Do not use Gutenberg as the primary editing interface for the custom website content when the project requires the ACF-managed editing experience.
- Do not use one generic WYSIWYG field for the entire website.
- Do not require the client to edit raw HTML.
- Do not hardcode frontend content that should be editable.
- Do not create duplicate field systems for the same content.
- Do not assume ACF Pro is installed or licensed until verified.

Use structured ACF Pro field groups and a clean editing interface suitable for a non-developer.

### Appropriate field types

Use the field type that matches the content:

- Text
- Textarea
- WYSIWYG only when rich text is genuinely needed
- Image
- Gallery
- Link
- URL
- Email
- Number
- True/False
- Select
- Radio
- Checkbox
- Repeater
- Flexible Content where justified
- Group
- Clone where useful
- Relationship or Post Object where appropriate

For headings, subtitles, labels, button text and URLs, prefer dedicated structured fields rather than unnecessary WYSIWYG editors.

---

## 5. Critical requirement — prefill all existing HTML content

Every existing content item in the approved HTML website must be migrated into the appropriate WordPress backend field.

### Text

Include, where present:

- Main headings and subheadings
- Paragraphs and body copy
- Eyebrows and labels
- Button text
- Navigation labels
- Footer text
- Card titles and descriptions
- Watermark text
- Banner text
- Section titles
- Form labels and placeholders
- Testimonials and attributions
- FAQ questions and answers
- Contact details
- Legal text, footnotes and disclaimers
- All other visible text

### Images and media

Include, where present:

- Logo and favicon
- Hero and banner images
- Section and card images
- Background images
- Gallery images
- Icons and illustrations
- Decorative images where their management is required
- Videos and media references
- Downloadable documents

### Links and other content

Include:

- Internal page links
- Anchor links
- External links
- Email and telephone links
- Social media links
- CTA URLs
- Navigation structure
- Footer content
- Cards and repeaters
- Existing forms
- Existing section order
- Animation configuration when it is intended to be content-managed

**Do not create an empty WordPress theme that requires all original content to be manually re-entered.**

The first successful WordPress installation must display the same approved content as the original HTML website.

---

## 6. Every editable field must support real editing

For every editable content field, verify:

1. The field exists in the backend.
2. The original HTML content is prefilled.
3. The admin can edit the value.
4. The admin can clear the value.
5. The value can be saved.
6. The value can be deleted where applicable.
7. The frontend reflects the saved change.
8. No unwanted default content appears after clearing.
9. No hardcoded content overrides the field.
10. No unrelated field value is displayed.

### Images

- Original images must be prefilled.
- Admin can replace an image.
- Admin can remove an image from its field.
- Admin can delete or clear the field value.
- Frontend updates correctly.
- Missing images do not produce broken image elements.
- Use an approved fallback only when required.
- If no fallback is required, hide the image area gracefully.
- Never automatically restore an old image after the admin removes it.

### Repeaters and galleries

Test:

- Add item
- Edit item
- Reorder item
- Delete item
- Empty repeater/gallery
- One item
- Multiple items
- Large item count

### Buttons

- Edit label and URL.
- Edit target behavior where required.
- Clear label and URL.
- Verify empty-button behavior.
- Ensure no empty or unintended button is rendered.

---

## 7. ACF field architecture

Build the backend from the actual HTML structure. The examples below are starting points, not mandatory sections to add to every project.

### Global theme settings

Potential fields:

- Logo and favicon
- Brand colors where required
- Typography settings where required
- Header settings
- Footer settings
- Social links
- Global contact details
- Global SEO defaults

### Homepage

Create organized field groups for the actual homepage sections, such as:

- Hero/banner
- About/introduction
- Services
- Features
- Statistics
- Testimonials
- FAQ
- CTA
- Other existing sections

### Inner pages

Each inner page must have the appropriate fields for:

- Page title
- Banner content
- Section headings and body content
- Images
- Buttons and links
- Existing page-specific components
- SEO fields where required

### Reusable components

Use reusable field structures where the HTML contains repeated patterns, such as:

- Buttons
- Images
- Cards and icon cards
- Testimonials
- FAQs
- Galleries
- CTA sections
- Contact details

Do not duplicate field structures unnecessarily. Do not introduce fields that have no real content-management purpose.

---

## 8. Frontend-to-backend field mapping

Create a complete mapping between each editable HTML element and its ACF field.

Example:

| HTML element | ACF field name | Prefilled | Editable | Frontend verified |
|---|---|---:|---:|---:|
| Hero heading | `hero_heading` | Yes | Yes | Yes |
| Hero subtitle | `hero_subtitle` | Yes | Yes | Yes |
| Hero image | `hero_image` | Yes | Yes | Yes |
| CTA label | `hero_cta_label` | Yes | Yes | Yes |
| CTA URL | `hero_cta_url` | Yes | Yes | Yes |
| Section heading | `section_heading` | Yes | Yes | Yes |
| Card title | `card_title` | Yes | Yes | Yes |
| Card image | `card_image` | Yes | Yes | Yes |

Build the real mapping from the actual project.

Before completion, verify:

- No editable HTML text is missing from the backend.
- No editable image is missing from the backend.
- No backend field is disconnected from the frontend.
- No wrong field is mapped to another element.
- No field is duplicated unnecessarily.
- No hidden hardcoded content overrides a field.
- No field exists without a valid purpose.
- No editable frontend element lacks an appropriate field.

---

## 9. Custom WordPress theme architecture

Create a proper custom WordPress theme. Adapt the structure to the actual project rather than forcing unnecessary files.

Suggested structure:

```text
custom-theme/
├── style.css
├── functions.php
├── front-page.php
├── page.php
├── single.php
├── archive.php
├── 404.php
├── header.php
├── footer.php
├── template-parts/
├── inc/
├── assets/
│   ├── css/
│   ├── js/
│   ├── images/
│   └── fonts/
└── acf-json/
```

Requirements:

- Use WordPress template functions correctly.
- Include `wp_head()` and `wp_footer()`.
- Enqueue assets with `wp_enqueue_style()` and `wp_enqueue_script()`.
- Use WordPress navigation menus where appropriate.
- Use WordPress media/image functions.
- Use ACF field functions correctly.
- Escape output in the correct context.
- Sanitize and validate inputs.
- Avoid unnecessary inline CSS and JavaScript.
- Avoid hardcoded absolute URLs and filesystem paths.
- Avoid duplicate CSS and JavaScript.
- Avoid unnecessary plugins.
- Do not modify WordPress core.
- Do not modify third-party plugin source files.
- Prefer a custom theme over modifying an unrelated commercial theme unless explicitly instructed.

Use ACF Local JSON or another approved field-group deployment method where appropriate. Verify field groups exist in the target environment; do not assume they were deployed merely because they exist locally.

---

## 10. Exact design parity

The WordPress frontend must match the approved HTML website.

Compare:

- Header and logo
- Navigation
- Hero
- Typography and font loading
- Colors
- Spacing, padding and margins
- Borders, radii and shadows
- Cards and grids
- Images and backgrounds
- Icons and buttons
- Hover and active states
- Animations and scroll effects
- Sticky elements
- Footer
- Every inner page

Do not change the design merely because WordPress has been introduced.

Preserve existing animation libraries and behavior where possible, including GSAP, ScrollTrigger, Swiper or other libraries already used by the source project. Ensure animations do not cause layout jumps, content overlap, broken mobile layouts, excessive delays, inaccessible navigation or hidden content.

---

## 11. Responsive behavior

Test the converted website across:

- Wide desktop
- Standard desktop
- Laptop
- Tablet portrait and landscape
- Mobile portrait and landscape
- Android Chrome
- iOS Safari
- Chrome, Edge and Firefox
- Safari where applicable

Check:

- No unintended horizontal scrolling
- No clipping or overlap
- No broken grids or cards
- No broken navigation or footer
- No broken forms or dropdowns
- No broken animations
- Correct image ratios and cropping
- No text or button overflow
- No fixed element covering content
- Correct mobile menu and touch behavior
- Correct footer accordion behavior where present
- Correct viewport behavior on iOS
- Correct theme readability where light/dark themes exist

Do not depend on hover-only interactions for mobile users.

---

## 12. Forms and validation

Inspect all existing HTML forms and convert them into functional WordPress forms.

Preserve:

- Correct fields
- Labels and placeholders
- Required/optional behavior
- Validation rules
- Success and failure states
- Email notifications
- Entry handling where required
- Spam protection where required

Test empty values, whitespace-only values, missing required fields, invalid/valid email, invalid/valid phone, boundary lengths, special characters, invalid input types, file upload failures and duplicate submissions where relevant.

Requirements:

- Client-side and server-side validation
- Secure input handling
- No unexpected redirects
- No 404 after submission
- No PHP or JavaScript errors
- No exposed sensitive data
- Correct SMTP configuration and recipient
- Correct admin notification
- User confirmation email where required
- reCAPTCHA, honeypot or equivalent protection where required

If the project already uses an approved form plugin, use it where appropriate. Do not create duplicate form systems unnecessarily.

---

## 13. Navigation and URL validation

Verify:

- Header and footer links
- CTA and card links
- Social links
- Email and telephone links
- Breadcrumbs and anchor links
- Navigation arrows and carousels
- Pagination
- 404 page links
- Mobile menu links

Check for broken links, unintended redirects, unavailable destinations, incorrect anchors, skipped carousel items, incorrect counters, buttons pointing unintentionally to the homepage or 404 pages, duplicate menu items and unwanted menu items.

All URLs must be editable where the content requires it.

---

## 14. WordPress admin cleanup

The admin panel must contain only relevant content-management options.

Remove or hide unwanted project items such as unused post types, taxonomies, pages, admin menus, demo content, dashboard widgets and duplicate management options.

Do not remove WordPress core functionality unnecessarily.

ACF field groups must be clearly named, ordered, grouped by page/component, easy to understand and free of unused or confusing fields.

Do not expose a backend field unless it has a valid frontend or documented administrative purpose.

---

## 15. Empty states and default values

Test every editable section after clearing content.

Examples:

- Empty heading, subtitle or paragraph
- Empty button label or URL
- Empty image, icon or watermark
- Empty gallery or repeater
- Empty iframe
- Empty optional section
- Missing card item

Expected behavior:

- No unwanted default content
- No broken images or links
- No empty bullets
- No PHP warnings or JavaScript errors
- No unexpected blank spaces
- No broken layout
- No old content restored automatically
- No hidden hardcoded fallback unless explicitly required

Fallback content must be intentional, consistent and documented.

---

## 16. Image and media management

Migrate all original images appropriately into the WordPress Media Library and connect editable images to ACF image fields.

Verify:

- Upload, replacement, removal and deletion
- Correct image URL and dimensions
- Correct crop, focal point and `object-fit`
- Background image behavior
- Gallery behavior
- Alt text
- Responsive image behavior
- Lazy loading
- Image optimization

Do not hardcode images that should be editable. Do not display broken images when optional media is missing. Do not substitute supplied assets with stock imagery without approval.

---

## 17. SEO and URL preservation

Implement and verify:

- Unique page titles and meta descriptions
- Correct H1 and heading hierarchy
- Canonical URLs
- Open Graph metadata and social images
- XML sitemap
- `robots.txt`
- Correct index/noindex and nofollow behavior
- SEO-friendly URLs
- Image alt text
- Structured data where appropriate
- No duplicate content
- No accidental staging indexing

Inventory source URLs before migration. Preserve existing URLs where practical. For every changed or retired URL with continuing value, create an approved redirect to the closest relevant destination. Avoid redirect chains, loops and blanket redirects to the homepage.

Do not add unsupported structured data or accidental production `noindex` directives.

---

## 18. HTML, CSS, JavaScript and PHP validation

Before completion:

- Validate HTML.
- Check duplicate IDs and invalid nesting.
- Check missing closing tags and invalid attributes.
- Check form label associations and image alt attributes.
- Check CSS errors.
- Check JavaScript console errors and uncaught exceptions.
- Check missing assets and fonts.
- Check broken image URLs and mixed content.
- Check unnecessary scripts and styles.
- Check debug output, PHP warnings and fatal errors.

---

## 19. Performance

Test representative homepage, inner, form, media-heavy and dynamic pages on mobile and desktop.

Review:

- Load time
- LCP, CLS and INP where available
- Render-blocking resources
- Unused CSS and JavaScript
- Image and font optimization
- Lazy loading
- Caching
- Server response time
- Plugin impact
- Third-party scripts
- Excessive animations
- Repeated API calls
- Database queries where applicable

Avoid unnecessary delays, layout shifts, oversized images, plugins and scripts. A load time under three seconds may be used as a practical project target where hosting and page complexity reasonably allow it. Retest after optimization.

---

## 20. Security

Verify:

- HTTPS and valid SSL
- Updated WordPress, theme and plugins
- Strong admin authentication and appropriate permissions
- Unused plugins/themes removed safely
- Login and brute-force protection where required
- Secure uploads
- Input sanitization and output escaping
- Nonces for protected actions
- Safe database queries
- Secure email handling
- Security headers
- Directory listing disabled
- Sensitive files, debug logs and backups protected
- Development and Git files not publicly exposed
- No critical security findings

Never expose API keys, passwords, SMTP credentials or private configuration values in frontend code or public repositories.

---

## 21. Accessibility

Verify:

- Keyboard navigation and visible focus
- Logical tab order
- Appropriate image alt text
- Form labels and accessible error messages
- Meaningful button names and link text
- Sufficient color contrast
- Usable touch targets
- Accessible dropdowns and modals
- Logical headings
- Reduced-motion behavior where applicable
- No hover-only essential functionality

---

## 22. 404 page and error handling

Create and verify a proper 404 page with the correct title and message, working homepage action, correct navigation, responsive layout, required theme appearance and no PHP errors, broken buttons or placeholder content.

---

## 23. Required three-state testing

Do not test only with the original prefilled content. Test the website in three states.

### State 1 — Normal

All content and images are filled. Verify that the WordPress site matches the approved HTML design.

### State 2 — Empty

Clear optional fields, images, links and repeaters. Verify no broken images, unwanted defaults, broken layouts or errors.

### State 3 — Stress

Test:

- Very long headings and paragraphs
- Short content
- Multiple repeater items
- Many gallery images
- Missing images and links
- Invalid form data
- Narrow mobile widths
- Light and dark themes where present
- Repeated clicks
- Navigation arrows
- Empty sections

The website must remain usable and visually stable.

---

## 24. Universal regression checklist

### Branding
- [ ] Favicon and logo displayed
- [ ] Browser title correct
- [ ] Fonts loaded
- [ ] Branding consistent

### Navigation
- [ ] Header, footer and mobile menu work
- [ ] Dropdowns, breadcrumbs and anchors work
- [ ] CTA buttons and links work
- [ ] No broken links or unwanted menus
- [ ] Carousels and arrows work correctly

### CMS / ACF
- [ ] All original content prefilled
- [ ] All original images prefilled
- [ ] Editable text, images, buttons and links have fields
- [ ] Fields save and update frontend
- [ ] Fields can be cleared
- [ ] Images can be removed and replaced
- [ ] Repeaters work
- [ ] No unnecessary or missing fields
- [ ] No hardcoded editable content
- [ ] No Classic Editor dependency for the custom content workflow

### Forms
- [ ] Empty and invalid values tested
- [ ] Required fields work
- [ ] Valid submission works
- [ ] Success and failure messages work
- [ ] Email notifications and SMTP verified
- [ ] Spam protection verified where required
- [ ] No unexpected redirects or 404 after submission

### Responsive
- [ ] Desktop, tablet and mobile checked
- [ ] iOS Safari and Android Chrome checked where available
- [ ] No horizontal scroll, overlap or clipping
- [ ] Cards, forms, footer and animations work

### SEO and quality
- [ ] Titles, descriptions, H1 and hierarchy checked
- [ ] Canonical, sitemap and robots checked
- [ ] Alt text and Open Graph checked
- [ ] No accidental noindex
- [ ] HTML/CSS/JS/PHP validation completed
- [ ] Security, performance and accessibility reviewed
- [ ] 404 page reviewed
- [ ] Full regression completed

---

## 25. Required deliverables

At the end of conversion, provide:

1. Completed custom WordPress theme.
2. ACF Pro field groups and their deployment method.
3. Prefilled content.
4. Prefilled images and required media.
5. WordPress template files.
6. Required CSS and JavaScript.
7. Functional forms.
8. Responsive layouts.
9. SEO configuration.
10. Security configuration.
11. 404 page.
12. Complete ACF field mapping document.
13. List of hardcoded content that remains and why.
14. List of features that could not be implemented.
15. QA checklist with PASS / FAIL / N/A status.
16. List of remaining defects.
17. Theme installation and activation instructions.
18. Instructions for managing content through WordPress admin.

---

## 26. Claude Code implementation instructions

When asked to convert an HTML website:

1. Read the root `CLAUDE.md` and applicable project standards.
2. Query Graphify for existing source inventory, architecture, design decisions and migration progress.
3. Inspect the complete source project before modifying code.
4. Create the page, asset, content and interaction inventories.
5. Create the ACF field architecture and complete field mapping.
6. Present an implementation plan before major conversion work.
7. Preserve approved HTML content and design.
8. Prefill all content and images into the appropriate ACF fields.
9. Build the custom theme and reusable templates.
10. Connect every editable frontend element to its correct backend field.
11. Test edit, save, clear, remove and delete behavior.
12. Run normal, empty and stress-state testing.
13. Run responsive, functional, SEO, accessibility, security and performance QA.
14. Record blockers and unresolved content questions.
15. Update project status and Graphify with verified implementation details.

### Stop and obtain approval before

- Redesigning or materially changing the approved HTML
- Rewriting or removing approved content
- Deleting source pages or assets
- Changing important URLs without an approved redirect plan
- Overwriting production content or databases
- Installing paid plugins or services
- Changing the agreed CMS content model in a way that affects the editor workflow

Do not invent missing content, assets, URLs, client approvals or test results.

---

## 27. Final acceptance criteria

The project is complete only when:

- WordPress visually matches the approved HTML design.
- All existing HTML content is prefilled.
- All existing HTML images are prefilled.
- All required content is editable through ACF Pro.
- Images can be replaced and removed.
- Backend editing is organized and understandable.
- Frontend correctly reflects backend changes.
- Forms and validation work.
- Navigation and interactions work.
- Responsive behavior is correct.
- SEO, performance, security and accessibility have been reviewed.
- No critical bugs, broken links or broken images remain.
- No unwanted default content or unnecessary admin fields remain.
- No critical console or PHP errors remain.
- Full regression testing is complete.
- Required deliverables and outstanding defects are documented.

**Final instruction:** First inspect the complete HTML project and create the implementation plan and ACF field mapping. Then implement the conversion. Do not skip inspection, content migration, ACF creation, field mapping verification, empty-state testing, responsive testing or the universal QA checklist.

**Core principle:** Preserve the approved HTML website faithfully, make every required content item manageable through a professional ACF Pro backend, and verify that every backend change is reflected correctly on the frontend.
