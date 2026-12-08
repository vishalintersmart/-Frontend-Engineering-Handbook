# WordPress Website Engineering Standards — Complete Development, Launch & Handover Pack

**Collection:** Documents 23–30 combined  
**Scope:** WordPress website development, HTML-to-WordPress conversion, custom PHP, WooCommerce, SEO, admin experience, media optimization, production launch and handover  
**Intended user:** Claude Code, WordPress developers, QA engineers and website project leads

This file combines the remaining eight standards into one reusable reference. Each chapter can be applied independently or together as part of a website project.

---

# Document 23 — WordPress Theme Development, Template Hierarchy & Reusable Component Architecture

## 23.1 Objective

Build WordPress themes that are maintainable, modular, secure and faithful to the approved design. Reuse components without creating unnecessary abstraction or changing the site's content and behavior.

## 23.2 Inspect before development

Inspect:

- Active theme and child theme.
- Existing template files and template hierarchy.
- Theme setup and `functions.php`.
- CSS, JavaScript, fonts and media assets.
- Navigation and footer implementation.
- Page templates and custom post type templates.
- ACF field groups and dynamic content.
- Existing shortcodes, blocks and widgets.
- Plugin dependencies and enqueue logic.

Do not replace an existing theme architecture before understanding its dependencies.

## 23.3 Theme architecture

Use the WordPress template hierarchy rather than routing every page through one generic template.

Common templates:

- `front-page.php`
- `home.php`
- `page.php`
- `single.php`
- `archive.php`
- `single-{post_type}.php`
- `archive-{post_type}.php`
- `taxonomy-{taxonomy}.php`
- `search.php`
- `404.php`
- `header.php`
- `footer.php`

Suggested organization:

```text
theme/
├── assets/
│   ├── css/
│   ├── js/
│   ├── images/
│   └── fonts/
├── inc/
│   ├── setup.php
│   ├── enqueue.php
│   ├── template-functions.php
│   └── integrations.php
├── template-parts/
│   ├── header/
│   ├── footer/
│   ├── sections/
│   └── components/
├── templates/
├── functions.php
├── style.css
├── header.php
├── footer.php
├── index.php
├── front-page.php
├── page.php
└── 404.php
```

Adapt this structure to the project. Do not create empty folders or files just to follow a template.

## 23.4 Reusable components

Identify repeated elements such as:

- Header and navigation.
- Footer.
- Buttons and links.
- Cards.
- Breadcrumbs.
- Section headings.
- CTA blocks.
- Testimonials.
- FAQ accordions.
- Forms.
- Pagination.
- Related content.

Extract a component when it is genuinely reused or has a clear independent responsibility.

Keep component inputs explicit. Avoid components that depend on undocumented global variables or hidden page-specific assumptions.

## 23.5 Template parts

Use `get_template_part()` for reusable template sections. Pass data explicitly where appropriate and keep template parts focused.

Do not duplicate an entire page template just to change one section. Conversely, do not force unrelated page layouts into one template with dozens of conditional branches.

## 23.6 Theme setup and assets

Use appropriate WordPress setup APIs:

- `add_theme_support()`
- `register_nav_menus()`
- `add_image_size()`
- `wp_enqueue_style()`
- `wp_enqueue_script()`

Enqueue assets through WordPress APIs. Declare dependencies and versions correctly. Load page-specific assets only where needed.

Avoid hardcoded script tags in templates when an enqueue is appropriate. Avoid loading duplicate versions of libraries already provided by the project.

## 23.7 Design system preservation

For an approved design or HTML conversion:

- Preserve typography, colors, spacing and layout.
- Preserve content and section order.
- Preserve responsive behavior.
- Preserve interactions and animation.
- Keep CSS scoped and predictable.
- Do not introduce a new design system without approval.
- Do not add generic AI-looking card layouts or decorative elements without design justification.

## 23.8 Accessibility and semantics

Use semantic HTML, correct heading hierarchy, meaningful link text, keyboard-accessible controls, visible focus states and appropriate ARIA only where native HTML is insufficient.

Do not use a `div` or `span` as an interactive control when a native button or link is appropriate.

## 23.9 Definition of done

- Correct template hierarchy is used.
- Repeated components are maintainable.
- Assets are enqueued correctly.
- No unnecessary duplicate libraries are loaded.
- Existing design and content are preserved.
- Responsive and accessibility checks pass.
- Theme and plugin dependencies are documented.

---

# Document 24 — WordPress Custom PHP Development, Hooks, Filters, AJAX & Shortcodes

## 24.1 Objective

Implement custom WordPress functionality using secure, maintainable PHP and WordPress APIs. Avoid core modifications, unsafe database access and unstructured code in `functions.php`.

## 24.2 Choose the correct location

Place code according to its responsibility:

- Theme: presentation-specific behavior.
- Child theme: approved parent-theme customizations.
- Site-specific plugin: functionality that should survive theme changes.
- Reusable plugin: functionality intended for multiple sites.
- Must-use plugin: critical functionality that must always load, where justified.

Do not place essential business logic in a theme if changing the theme should not remove that functionality.

## 24.3 PHP coding standards

- Follow the project's PHP version and WordPress coding conventions.
- Use clear names and consistent formatting.
- Use namespaces or unique prefixes to avoid collisions.
- Keep functions focused.
- Avoid global state where possible.
- Add PHPDoc for non-obvious functions and public interfaces.
- Handle missing values and unexpected types.
- Avoid deprecated PHP and WordPress functions.
- Do not suppress errors as a substitute for fixing them.

## 24.4 Hooks and filters

Use actions and filters for WordPress lifecycle integration.

Common hooks include:

- `after_setup_theme`
- `init`
- `wp_enqueue_scripts`
- `admin_enqueue_scripts`
- `template_redirect`
- `save_post`
- `pre_get_posts`
- `rest_api_init`
- `wp_ajax_{action}`
- `wp_ajax_nopriv_{action}`

Before registering a callback, understand its execution timing, priority and accepted arguments.

Avoid changing unrelated queries or removing plugin callbacks without proving the impact.

## 24.5 Secure request processing

For every request:

1. Verify the HTTP method and expected payload.
2. Validate the request data.
3. Verify nonce/CSRF protection where appropriate.
4. Check user capability for privileged operations.
5. Sanitize values for their intended storage type.
6. Use safe database APIs.
7. Escape output at render time.
8. Return a controlled response.
9. Log only necessary diagnostic information.

A nonce is not authorization. Always check permissions separately.

## 24.6 AJAX endpoints

For authenticated AJAX:

- Register the appropriate `wp_ajax_` action.
- Verify nonce.
- Check capability.
- Validate all input.
- Return structured JSON using WordPress response functions.
- Handle errors explicitly.

For unauthenticated AJAX:

- Use `wp_ajax_nopriv_` only when public access is genuinely required.
- Add rate limiting or abuse protection for public endpoints.
- Do not expose private records or privileged operations.
- Validate all request data on the server.

Do not rely on frontend JavaScript validation for security.

## 24.7 Shortcodes

Use shortcodes only where they are appropriate for the content workflow.

- Use a unique shortcode name.
- Accept documented attributes.
- Validate and normalize attributes.
- Escape rendered output.
- Return output rather than echoing it.
- Avoid performing expensive database operations on every render.
- Avoid using shortcodes as a substitute for a proper template architecture.

## 24.8 REST API and custom endpoints

For custom REST endpoints:

- Register a unique route and namespace.
- Define methods explicitly.
- Use a permission callback.
- Validate and sanitize arguments.
- Return appropriate status codes.
- Avoid exposing sensitive data.
- Document response shape and error behavior.

Never use a permission callback that allows unrestricted access by accident.

## 24.9 Database access

Prefer WordPress APIs and query functions. When direct SQL is necessary:

- Use `$wpdb`.
- Use `$wpdb->prepare()` for dynamic values.
- Validate table and column identifiers separately.
- Avoid raw concatenation of user input.
- Understand transaction and data integrity implications.
- Document custom schema and migration behavior.

Do not run destructive SQL without a verified backup and explicit approval.

## 24.10 File operations and uploads

Use WordPress filesystem and upload APIs where appropriate. Validate file type, size and authorization. Do not trust client-provided filenames or MIME types. Prevent executable uploads and public access to private files.

## 24.11 Definition of done

- Code is in the correct functionality layer.
- WordPress APIs are used appropriately.
- Requests are validated and authorized.
- Output is escaped.
- AJAX and REST endpoints have permission controls.
- Database queries are safe.
- Errors are handled and logged safely.
- No WordPress core or vendor files are modified.

---

# Document 25 — WordPress WooCommerce Development & E-commerce QA

## 25.1 Objective

Build and maintain WooCommerce stores with reliable product, cart, checkout, payment, order and customer workflows.

Apply this chapter only when WooCommerce is part of the project.

## 25.2 Discovery

Inspect:

- WooCommerce version.
- WordPress and PHP versions.
- Active theme and child theme.
- WooCommerce extensions.
- Product types.
- Payment gateways.
- Shipping methods.
- Tax configuration.
- Currency and locale.
- Checkout architecture.
- Order storage configuration, including HPOS where enabled.
- Email notifications.
- Webhooks and integrations.

Do not assume the store uses the default checkout or order data architecture.

## 25.3 Product architecture

Test and configure applicable product types:

- Simple.
- Variable.
- Grouped.
- External/affiliate.
- Virtual.
- Downloadable.
- Subscription or booking products only when the relevant extension is installed.

Verify:

- Product title and description.
- Price and sale price.
- SKU.
- Stock status and quantity.
- Product image and gallery.
- Attributes and variations.
- Shipping and tax settings.
- Download permissions.
- Visibility and catalog status.

## 25.4 Cart and checkout

Test the complete customer journey:

1. Browse product.
2. Select options or variation.
3. Add to cart.
4. Update quantity.
5. Remove item.
6. Apply and remove coupon.
7. Calculate shipping.
8. Enter billing and shipping information.
9. Validate required fields.
10. Select payment method.
11. Place order.
12. Verify confirmation and order status.

Test empty cart, invalid coupon, out-of-stock product, invalid address, payment failure and interrupted checkout.

## 25.5 Payment gateway safety

- Use sandbox/test mode for QA.
- Never use real customer card details for testing.
- Do not store raw card data in WordPress.
- Verify gateway callbacks and webhook signatures.
- Confirm order status transitions.
- Verify duplicate payment and duplicate callback handling.
- Test refund workflows where in scope.
- Keep gateway secrets server-side.
- Do not log tokens or payment credentials.

Do not claim a payment integration works merely because the gateway settings page says connected.

## 25.6 Orders and transactional data

Verify:

- Order creation.
- Order status transitions.
- Customer notifications.
- Admin notifications.
- Taxes and shipping totals.
- Discounts.
- Refunds.
- Failed and cancelled orders.
- Guest checkout, if enabled.
- Customer account order history.
- HPOS compatibility, if enabled.

Do not overwrite production order data with an older staging database.

## 25.7 Shipping, taxes and currency

Test representative locations and order values. Verify zone matching, shipping rates, free-shipping thresholds, tax calculation and currency formatting against the approved business rules.

Do not invent tax or shipping policy. Confirm business rules with the site owner.

## 25.8 Store emails

Test new order, processing, completed, failed, cancelled, refunded and customer account emails as applicable. Verify sender identity, recipients, content and SMTP delivery independently.

## 25.9 E-commerce security and performance

- Keep WooCommerce and extensions updated through a controlled process.
- Restrict admin capabilities.
- Protect checkout and account endpoints.
- Use HTTPS throughout.
- Avoid exposing customer information.
- Cache public catalog pages carefully.
- Do not cache cart, checkout, account or personalized responses incorrectly.
- Optimize product imagery.
- Monitor checkout errors and payment failures.

## 25.10 Definition of done

- Product data and variations work.
- Cart and checkout workflows pass.
- Payment gateway is tested in the correct mode.
- Order statuses and notifications are correct.
- Shipping, taxes and coupons follow approved rules.
- Customer data is protected.
- Critical store pages work on mobile and supported browsers.
- Transactional data is preserved and backups are verified.

---

# Document 26 — WordPress SEO, Schema, Indexing & Redirect Implementation

## 26.1 Objective

Implement technically sound SEO without changing approved content or making unsupported ranking promises.

## 26.2 Discovery and baseline

Inspect:

- Current indexability.
- SEO plugin and configuration.
- XML sitemap.
- `robots.txt`.
- Canonical URLs.
- Meta titles and descriptions.
- Heading structure.
- Open Graph and social metadata.
- Structured data.
- Redirects.
- Internal links.
- Image alt text.
- Search Console and analytics access, if provided.

Record the existing baseline before changes.

## 26.3 Indexability

For each page, determine whether it should be indexable.

Check:

- HTTP status.
- Meta robots directives.
- `X-Robots-Tag` headers where relevant.
- Canonical URL.
- Sitemap inclusion.
- Internal discoverability.
- Robots.txt rules.
- Duplicate and thin page handling.

Do not block CSS, JavaScript or required resources indiscriminately. Do not leave staging sites indexable unintentionally.

## 26.4 Metadata

Use one agreed SEO system. Avoid multiple plugins generating duplicate titles, descriptions or schema.

For important pages verify:

- Unique, descriptive title.
- Useful meta description.
- Correct canonical.
- Social title and description.
- Social preview image.
- Appropriate index/follow directives.

Do not keyword-stuff metadata or invent business claims.

## 26.5 Heading and content structure

- Use one clear primary page heading where appropriate.
- Maintain logical heading hierarchy.
- Use descriptive link text.
- Preserve approved copy unless content editing is requested.
- Avoid empty headings and duplicated titles.
- Ensure important content is available in crawlable HTML.

## 26.6 Structured data

Use schema types that accurately describe visible page content and the business.

Potential types include:

- Organization.
- LocalBusiness, when applicable.
- WebSite.
- WebPage.
- Article or BlogPosting.
- Product.
- BreadcrumbList.
- Event, where applicable.

Requirements:

- Use valid JSON-LD.
- Do not mark up content that is not visible or accurate.
- Avoid duplicate conflicting schema.
- Verify required and recommended properties.
- Test with appropriate structured-data validation tools.
- Do not promise rich-result eligibility or ranking.

## 26.7 Redirects and URL changes

Before changing URLs:

1. Inventory current URLs.
2. Identify destination URLs.
3. Map old URLs to the most relevant new pages.
4. Use permanent redirects for permanent moves.
5. Avoid redirect chains and loops.
6. Preserve query parameters where required.
7. Update internal links and canonical URLs.
8. Test old and new URLs.
9. Record redirects for future maintenance.

Do not redirect every removed page to the homepage without a relevant replacement.

## 26.8 WordPress SEO checks

- Confirm the correct homepage setting.
- Confirm permalink structure.
- Confirm sitemap generation.
- Confirm search engine visibility setting.
- Check category and tag indexing policy.
- Check CPT and taxonomy archive settings.
- Check attachment page behavior.
- Check pagination and canonical behavior.
- Check SEO plugin conflicts.
- Check robots.txt and sitemap after migration.

## 26.9 Local SEO, where applicable

Verify consistent business name, address and phone information supplied by the business owner. Do not invent business details, opening hours, service areas or reviews.

## 26.10 Definition of done

- Indexability matches the approved strategy.
- Titles, descriptions and canonicals are checked.
- Sitemap and robots.txt are correct.
- Redirects are tested.
- Structured data is accurate and validated.
- No duplicate SEO output exists.
- Important pages are internally linked.
- SEO changes are documented without ranking guarantees.

---

# Document 27 — WordPress Admin UI, Dashboard & Editor Experience Standard

## 27.1 Objective

Make WordPress administration clear and efficient for the actual content editors while preserving WordPress security, usability and maintainability.

## 27.2 Understand editor roles

Identify the users who will manage the site:

- Administrator.
- Editor.
- Author.
- Contributor.
- Custom role, only where explicitly required.

Do not introduce new roles or change permissions without approval.

Map each editing task to the minimum capability required.

## 27.3 Admin information architecture

Organize menus and editing workflows around real tasks.

- Use clear menu labels.
- Group related custom post types.
- Remove clutter only when it is safe and approved.
- Avoid hiding important WordPress functionality.
- Keep frequently used actions discoverable.
- Provide contextual help where useful.

Do not rename standard WordPress concepts in ways that confuse editors.

## 27.4 ACF editor experience

- Use understandable field labels.
- Add concise instructions.
- Group fields into logical sections.
- Use tabs for long forms where helpful.
- Use clear repeater row labels.
- Set sensible minimum/maximum values.
- Use conditional logic to reduce clutter.
- Show image previews where useful.
- Keep field names technical but labels human-readable.
- Avoid asking editors to paste code.

## 27.5 Custom dashboard elements

Only add dashboard widgets that provide real value.

For each widget define:

- Purpose.
- Data source.
- User capability.
- Update frequency.
- Empty state.
- Error state.
- Performance impact.

Do not expose private information to users who lack permission.

## 27.6 Admin notices and feedback

Use clear feedback for save, publish, validation and integration states.

- Explain what happened.
- Explain what action is needed.
- Avoid exposing raw exceptions.
- Avoid persistent notices that cannot be dismissed unless critical.
- Do not show success if a save or external action failed.

## 27.7 Admin performance

- Avoid expensive queries on every admin page.
- Load custom assets only on relevant screens.
- Avoid duplicate editor libraries.
- Paginate large datasets.
- Do not make external API requests synchronously on every dashboard load.
- Cache appropriate non-sensitive data.
- Handle remote service failures gracefully.

## 27.8 Admin security

- Enforce capability checks.
- Protect custom actions with nonces.
- Validate and sanitize input.
- Escape output.
- Avoid exposing settings to unauthorized roles.
- Keep secrets out of visible fields where possible.
- Audit custom user-management operations.

## 27.9 Editor acceptance testing

Test with representative editor permissions:

- Create and edit a page.
- Update ACF fields.
- Replace and remove images.
- Add, reorder and delete repeater rows.
- Preview changes.
- Save draft.
- Publish or update.
- Use menus and media library.
- Confirm frontend changes.
- Confirm restricted users cannot access admin-only actions.

## 27.10 Definition of done

- Editors can complete their real tasks.
- Field labels and instructions are understandable.
- Permissions are least-privilege.
- Admin feedback is clear.
- Custom admin screens are responsive and accessible.
- No unnecessary dashboard clutter or performance cost is introduced.

---

# Document 28 — Website Content, Image & Media Optimization Standard

## 28.1 Objective

Deliver high-quality images, fonts, video and other media with appropriate file sizes, responsive behavior, accessibility and reliable content management.

## 28.2 Media inventory

Identify:

- Hero images.
- Background images.
- Logos.
- Icons and SVGs.
- Galleries.
- Product images.
- Team portraits.
- Video and audio.
- Downloadable documents.
- Custom fonts.
- Third-party embeds.

Record source, intended use, dimensions, format, licensing/ownership status and whether editors must be able to replace it.

## 28.3 Image format and sizing

Choose formats based on content and browser support:

- AVIF or WebP for suitable photographic and raster imagery.
- JPEG where compatibility or workflow requires it.
- PNG where transparency or lossless raster detail is needed.
- SVG for appropriate vector artwork, with safe handling.
- GIF only where its limitations are acceptable.

Do not convert every asset blindly. Compare visual quality and file size.

Generate image dimensions appropriate to actual display contexts. Avoid serving a huge original image into a small card.

## 28.4 Responsive images

Use WordPress image functions and responsive image sources where appropriate.

- Define appropriate image sizes.
- Use `srcset` and `sizes` through WordPress image APIs.
- Set intrinsic dimensions or aspect ratio to reduce layout shift.
- Use `object-fit` and `object-position` intentionally.
- Verify mobile crop behavior.
- Do not use CSS backgrounds for meaningful content images that need alt text.

## 28.5 Lazy loading and priority

- Lazy-load below-the-fold images where appropriate.
- Do not lazy-load the primary above-the-fold hero image without a reason.
- Use fetch priority selectively for the actual LCP image.
- Avoid eager-loading every image.
- Verify that lazy-loaded images appear reliably.
- Check image behavior in galleries, sliders and dynamic sections.

## 28.6 Image accessibility

- Write meaningful alt text for informative images.
- Use empty alt text for purely decorative images.
- Avoid repeating nearby captions verbatim.
- Do not stuff keywords into alt text.
- Ensure text embedded in images is also available as text where required.

## 28.7 Video and audio

- Use suitable codecs and dimensions.
- Provide poster images where appropriate.
- Avoid autoplay with sound.
- Respect reduced-motion and data-saving expectations.
- Provide captions or transcripts where required.
- Avoid loading large video assets before they are needed.
- Consider external hosting or streaming for large media when appropriate.
- Verify mobile playback and controls.

## 28.8 Fonts

- Load only required font families and weights.
- Prefer modern font formats where appropriate.
- Use `font-display` intentionally.
- Provide sensible fallback stacks.
- Avoid loading duplicate fonts from plugins and themes.
- Check layout shift and line wrapping after fonts load.
- Verify licensing and permitted web usage.

## 28.9 WordPress Media Library

- Use descriptive filenames where practical.
- Add useful alt text and captions where relevant.
- Avoid duplicate uploads.
- Preserve original assets when required by the workflow.
- Use appropriate image sizes.
- Check image replacement and deletion behavior in ACF.
- Do not delete media referenced by other pages without checking usage.

## 28.10 Media QA

Test:

- Broken and missing media.
- Wrong crop.
- Incorrect aspect ratio.
- Oversized files.
- Lazy-load behavior.
- Mobile resolution.
- SVG rendering.
- Font loading.
- Video playback.
- Layout shift.
- Alt text.
- Media replacement in admin.

## 28.11 Definition of done

- Media is visually appropriate and optimized.
- Responsive sources are correct.
- Layout shift is controlled.
- Accessibility text is appropriate.
- Fonts and videos load reliably.
- Editors can manage media as intended.
- No referenced assets are accidentally removed.

---

# Document 29 — WordPress Production Launch, Go-Live & Post-Launch QA Standard

## 29.1 Objective

Launch WordPress websites safely with verified functionality, security, SEO, email, performance and recovery readiness.

## 29.2 Pre-launch ownership and scope

Confirm:

- Approved production domain.
- Hosting and server access.
- DNS ownership.
- SSL responsibility.
- Content approval.
- Design approval.
- Form recipients.
- SMTP provider.
- Analytics and tracking requirements.
- SEO requirements.
- Backup and rollback owner.
- Launch window.
- Stakeholder approval.

Do not assume credentials, recipients or business rules. Obtain them through the approved secure process.

## 29.3 Pre-launch backup and deployment

- Create a verified file and database backup.
- Confirm restore instructions.
- Confirm the deployment package.
- Check environment-specific configuration.
- Check PHP and WordPress versions.
- Check file permissions.
- Confirm production secrets are configured securely.
- Remove development-only tools and sample content.
- Confirm debug output is not public.
- Verify staging is not accidentally exposed or indexed.

## 29.4 Domain, DNS and SSL

Verify:

- Correct A/AAAA/CNAME records.
- Correct hosting destination.
- SSL certificate validity.
- HTTPS redirect behavior.
- Canonical domain choice.
- `www`/non-`www` consistency.
- No mixed content.
- No redirect loops.
- No accidental staging-domain links.

Do not modify MX, SPF, DKIM or DMARC records without understanding the existing email setup and receiving approval.

## 29.5 Frontend launch checklist

- [ ] Homepage.
- [ ] All approved pages.
- [ ] Header and footer.
- [ ] Desktop navigation.
- [ ] Mobile navigation.
- [ ] Responsive layouts.
- [ ] Images and fonts.
- [ ] Animations and interactions.
- [ ] Forms and validation.
- [ ] Search and filters, if present.
- [ ] Custom post types and archives.
- [ ] 404 page.
- [ ] Privacy and terms links.
- [ ] External links.
- [ ] Downloads and embeds.

## 29.6 Forms and email

For every form:

- Submit valid data.
- Submit invalid data.
- Check required fields.
- Verify server-side processing.
- Verify notification recipients.
- Verify Reply-To behavior.
- Verify visitor acknowledgement where required.
- Confirm SMTP delivery to an approved test mailbox.
- Check spam protection.
- Confirm failure behavior.
- Check logs for sensitive data.

Do not treat an on-screen success message as proof of email delivery.

## 29.7 WordPress admin launch checks

- Admin login works.
- Correct user roles and capabilities.
- Pages can be edited.
- ACF fields save.
- Repeaters and flexible content work.
- Media can be uploaded and replaced.
- Menus can be edited.
- Preview and publish work.
- No fatal errors in admin.
- No unnecessary administrator accounts.

## 29.8 SEO launch checks

- Search engine visibility is enabled as approved.
- Sitemap is available.
- `robots.txt` is correct.
- Canonical URLs are correct.
- Titles and descriptions are present.
- Important pages are indexable.
- Redirects are tested.
- Structured data is validated where used.
- Staging URLs are not exposed in canonical or sitemap output.

## 29.9 Security launch checks

- HTTPS enforced.
- WordPress core, themes and plugins reviewed.
- No unused default accounts.
- Strong authentication and access controls.
- Secrets not committed or exposed.
- File permissions appropriate.
- Public directory listing disabled where applicable.
- Sensitive backup files not publicly accessible.
- Upload restrictions in place.
- Debug display disabled in production.
- Security headers reviewed where appropriate.

## 29.10 Performance and browser QA

- Test representative desktop and mobile viewports.
- Test supported browsers.
- Check PageSpeed/Lighthouse where available.
- Record actual metrics and test conditions.
- Check image optimization.
- Check caching behavior.
- Check console and network errors.
- Verify no horizontal overflow.
- Check Core Web Vitals where real field data is available.

Do not fabricate scores or promise a particular score without evidence.

## 29.11 Go-live sequence

1. Confirm final approval.
2. Confirm backup and rollback readiness.
3. Deploy files and database using the approved method.
4. Apply environment-specific settings.
5. Verify domain and HTTPS.
6. Clear relevant caches.
7. Test critical pages and workflows.
8. Verify forms and email.
9. Verify SEO and indexing settings.
10. Review logs.
11. Record defects and limitations.
12. Obtain launch sign-off.

## 29.12 Post-launch monitoring

Immediately after launch and during the agreed monitoring period:

- Check uptime.
- Check critical pages.
- Check form submissions.
- Check email delivery.
- Check PHP and server logs.
- Check SSL.
- Check redirects.
- Check analytics and tracking.
- Check search console/indexing signals where access exists.
- Check error rates and external integrations.

## 29.13 Definition of done

- Production deployment is verified.
- HTTPS and domain behavior are correct.
- Critical pages and workflows pass.
- Admin editing works.
- Forms and email are verified.
- SEO and security checks are complete.
- Backup and rollback are available.
- Known issues are disclosed.
- Stakeholder sign-off is recorded.

---

# Document 30 — Website Technical Documentation, Developer Guide & Handover Standard

## 30.1 Objective

Deliver a website that another developer or administrator can understand, operate, maintain and safely extend without depending on undocumented knowledge.

## 30.2 Documentation principles

- Document the actual implementation, not an intended architecture that was never built.
- Keep instructions concise and actionable.
- Record dependencies and versions.
- Explain important decisions and exceptions.
- Never include raw passwords, API keys, tokens or private credentials.
- Keep documentation updated when architecture changes.
- Avoid copying huge codebases into documentation.

## 30.3 Required project documentation

A completed website should have suitable documentation for:

1. Project overview.
2. Technology stack.
3. Repository and folder structure.
4. Local development setup.
5. Environment configuration.
6. WordPress theme and plugin architecture.
7. Custom post types and taxonomies.
8. ACF field groups and content model.
9. Integrations and external dependencies.
10. Deployment process.
11. Backup and restore.
12. QA and test results.
13. Known issues and limitations.
14. Maintenance and update procedure.
15. Client/admin editing guide.

Do not create irrelevant documents for components the project does not use.

## 30.4 Project overview

Record:

- Project name.
- Website purpose.
- Production URL.
- Staging URL, if applicable.
- Repository location.
- Hosting platform.
- Main technology stack.
- Project owner or responsible team.
- Current release/version.
- Current status.

Do not put private login credentials in this section.

## 30.5 Development setup

Document:

- Required software.
- Required runtime versions.
- Installation commands.
- Dependency installation.
- Local server startup.
- Build commands.
- Test commands.
- Environment variable names.
- Database setup.
- Media setup.
- Common troubleshooting.

Use placeholders for secrets and explain where authorized developers retrieve them securely.

## 30.6 WordPress architecture documentation

Record:

- Active theme and child theme.
- Custom plugins.
- Important third-party plugins.
- CPTs and taxonomies.
- ACF field groups.
- Template hierarchy and custom templates.
- Navigation menus.
- Custom functionality.
- Theme asset locations.
- Important hooks and integrations.
- Dependencies that must not be removed.

## 30.7 Content editing guide

Write instructions for the actual editor workflow:

- How to log in.
- How to edit pages.
- How to update headings and text.
- How to replace images.
- How to manage repeaters.
- How to manage custom post types.
- How to edit menus.
- How to manage forms, if applicable.
- How to preview and publish.
- What not to change.

Use the field names and labels present in the real website. Do not invent admin screens or menu items.

## 30.8 Integration documentation

For each integration record:

- Service name.
- Business purpose.
- Integration method.
- Plugin or code location.
- Environment variable names.
- Required permissions.
- Webhook endpoints, if applicable.
- Failure behavior.
- Test procedure.
- Responsible owner.
- Renewal or maintenance requirements.

Never record secret values. Do not expose private webhook signing secrets or API tokens.

## 30.9 Deployment documentation

Record:

- Deployment method.
- Build process.
- Target environment.
- Required environment variables.
- File and database deployment steps.
- Cache clearing steps.
- DNS/SSL dependencies.
- Post-deployment smoke tests.
- Rollback procedure.
- Responsible approver.

Distinguish manual steps from automated steps.

## 30.10 Backup and recovery documentation

Record:

- Backup method.
- Backup schedule or owner.
- Storage location reference.
- Retention policy.
- Restore procedure.
- Recovery contacts.
- Known recovery limitations.
- Last verified restore test.

Do not include public backup URLs or credentials.

## 30.11 QA and release documentation

Include:

- Test scope.
- Browsers and devices tested.
- Responsive viewports.
- Functional test results.
- Security checks.
- Performance results.
- SEO checks.
- Defects and severity.
- Outstanding limitations.
- Release approval.

Clearly distinguish tests that passed from tests that were blocked or not performed.

## 30.12 Known issues and technical debt

For each known issue, record:

- Description.
- Affected page or feature.
- Impact.
- Workaround, if any.
- Priority.
- Owner.
- Next action.

Do not hide known defects to make the handover appear complete.

## 30.13 Handover package

The final handover may include:

- Source repository reference.
- Production and staging URLs.
- Technology and dependency inventory.
- Admin editing guide.
- Deployment guide.
- Backup and recovery guide.
- Integration inventory.
- QA report.
- Known issues.
- License and renewal inventory.
- Support/maintenance responsibility.
- Secure credential transfer instructions.

Provide credentials only through an approved secure channel, not inside Markdown or Git.

## 30.14 Graphify and Claude Code project memory

Use Graphify as a concise project knowledge layer where it is installed and configured.

Update it when meaningful changes occur:

- Architecture decisions.
- New templates or content types.
- Plugin and integration changes.
- Database migrations.
- Deployment changes.
- Important defects and verified fixes.
- Outstanding tasks and constraints.

Keep secrets out of Graphify. Do not assume a Graphify command or schema; inspect the installed skill documentation and actual project setup first.

At the beginning of a new Claude Code session:

1. Read the project's entry instructions.
2. Inspect the current Graphify usage instructions.
3. Query the relevant project graph.
4. Confirm the current code state.
5. Continue from verified project facts rather than loading large, duplicated memory files unnecessarily.

## 30.15 Final handover checklist

- [ ] Project overview is accurate.
- [ ] Stack and versions are recorded.
- [ ] Repository structure is documented.
- [ ] Local setup works.
- [ ] Theme and plugin architecture is documented.
- [ ] CPTs, taxonomies and ACF groups are documented.
- [ ] Admin editing guide matches the real interface.
- [ ] Integrations are documented without secret values.
- [ ] Deployment steps are verified.
- [ ] Backup and recovery instructions exist.
- [ ] QA report is attached or referenced.
- [ ] Known issues are disclosed.
- [ ] License responsibilities are clear.
- [ ] Secure credential transfer is arranged.
- [ ] Graphify reflects the current verified architecture.

## 30.16 Definition of done

Handover is complete when a competent developer can understand the architecture, set up the project, deploy a change, verify the result and recover the website using the supplied documentation—without needing undocumented credentials or relying on the original developer's memory.

**Core principle:** A website is not fully delivered until its implementation, operation, maintenance and recovery can be understood by the next person responsible for it.

---

# Collection-wide Claude Code Operating Rules

Apply these rules across all eight chapters and alongside the earlier standards in this collection.

## A. Start with project reality

- Inspect the actual repository and environment.
- Read `CLAUDE.md` and relevant project documentation.
- Use Graphify if installed and configured.
- Inspect existing code before proposing replacements.
- Do not invent plugins, files, commands, APIs or configuration.

## B. Protect approved scope

- Do not redesign an approved website during a technical task.
- Do not rewrite content unless requested.
- Do not remove sections or functionality without approval.
- Do not change important URLs, database structures or production settings without an approved plan.
- Make the smallest maintainable change that solves the task.

## C. Protect secrets and production data

Never place passwords, API keys, PATs, SMTP credentials, private keys or session tokens in:

- Markdown standards.
- `CLAUDE.md`.
- Graphify.
- Git repositories.
- Screenshots.
- Console logs.
- Frontend code.

Use environment variables, ignored configuration files or an approved secrets manager.

Before destructive changes, verify backups and obtain required approval.

## D. Verify rather than assume

- Run the relevant build, lint and test commands.
- Inspect browser console and network errors.
- Test responsive behavior.
- Verify WordPress admin editing.
- Verify real form and email workflows.
- Record actual results.
- Mark unavailable tests as blocked or not tested.
- Do not claim success without evidence.

## E. Report every significant task

A completion report should include:

1. What changed.
2. Files and components affected.
3. Dependencies added or modified.
4. Tests executed and actual results.
5. Screenshots or evidence where useful.
6. Known issues and limitations.
7. Deployment or manual steps still required.
8. Graphify/documentation updates.

**Final operating principle:** Understand first, preserve what is approved, implement carefully, test the complete affected workflow, document verified results and never hide uncertainty.
