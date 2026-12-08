# 39 – Launch, Post-Launch and Handover

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every production launch and project handover. WordPress-specific lines are marked.
>
> **Related Chapters:** 22 Delivery, 32 HTML Release Gates, 33 and 34 WordPress, 36 Forms, 37 SEO, 38 Git and Release. Deep reference: `standards/WORDPRESS_WEBSITE_ENGINEERING_STANDARDS_DOCUMENTS_23_TO_30_COMPLETE.md` (documents 29 and 30).

---

# 1. Confirm ownership and scope before launch

Approved production domain, hosting and server access, DNS ownership, SSL responsibility, content approval, design approval, form recipients, SMTP provider, analytics and tracking, SEO requirements, backup and rollback owner, launch window, stakeholder approval.

Do not assume credentials, recipients or business rules. Get them through the approved secure channel.

# 2. Pre-launch backup and deployment

Verified file and database backup, restore instructions confirmed, deployment package confirmed, environment config checked, PHP/WordPress/Node versions checked, file permissions checked, production secrets configured securely, dev tools and sample content removed, debug output off, staging not exposed or indexed.

# 3. Domain, DNS, SSL

Correct A/AAAA/CNAME records, valid certificate, HTTP to HTTPS redirect, one canonical domain, `www`/non-`www` consistent, no mixed content, no redirect loops, no staging-domain links. Do not touch MX, SPF, DKIM or DMARC without approval (Chapter 38 §9).

# 4. Launch verification

- **Frontend:** homepage, all approved pages, header and footer, desktop and mobile navigation, responsive layouts, images and fonts, animations, forms, search and filters if present, custom post types and archives (WordPress), 404 page, privacy and terms links, external links, downloads and embeds.
- **Forms and email:** run the Chapter 36 matrix against production. Confirm SMTP delivery to an approved test mailbox, recipients, Reply-To, acknowledgement, spam protection, failure behaviour, no sensitive data in logs. An on-screen success message is not proof of delivery.
- **WordPress admin:** login works, correct roles, pages editable, ACF fields save, repeaters and flexible content work, media upload and replace, menus editable, preview and publish work, no fatal admin errors, no unnecessary administrator accounts.
- **SEO:** go-live indexing change applied as approved (Chapter 15 / 37), sitemap, `robots.txt`, canonicals, titles and descriptions, important pages indexable, redirects tested, structured data valid, staging URLs absent from canonicals and sitemap.
- **Security:** HTTPS enforced, core/theme/plugins reviewed, no default accounts, strong auth, no committed or exposed secrets, file permissions, directory listing off, backups not public, upload restrictions, debug display off, security headers reviewed (Chapter 32 §7), WordPress hardening list (Chapter 33 §10).
- **Performance and browsers:** representative viewports, supported browsers, measured PageSpeed/Lighthouse with the real test conditions, image optimization, caching, console and network errors, no horizontal overflow, Core Web Vitals from field data where it exists. Never fabricate or promise a score.

# 5. Go-live sequence

1. Confirm final approval. 2. Confirm backup and rollback readiness. 3. Deploy files and database by the approved method. 4. Apply environment settings. 5. Verify domain and HTTPS. 6. Clear caches. 7. Test critical pages and workflows. 8. Verify forms and email. 9. Verify SEO and indexing settings. 10. Review logs. 11. Record defects and limitations. 12. Get launch sign-off.

# 6. Post-launch monitoring

For the agreed period, check: uptime, critical pages, form submissions, email delivery, PHP and server logs, SSL, redirects, analytics and tracking, search-console indexing signals where access exists, error rates, external integrations.

# 7. Launch definition of done

Production deployment verified. HTTPS and domain behaviour correct. Critical pages and workflows pass. Admin editing works. Forms and email verified. SEO and security checks complete. Backup and rollback available. Known issues disclosed. Stakeholder sign-off recorded.

---

# Documentation and handover

A website is not delivered until the next person can understand, set up, deploy, verify and recover it.

## Documentation principles

Accurate (checked against the real code), concise, task-oriented, versioned with the code, no secrets, no unverifiable claims. Keep reusable rules in the handbook. Keep project facts in the project's own docs and `CLAUDE.md`.

## Handover package

- Source repository reference, production and staging URLs.
- Technology and dependency inventory with versions.
- Admin editing guide that matches the real interface.
- Deployment guide, backup and recovery guide.
- Integration inventory (names and purposes, no secret values).
- Theme/plugin architecture, CPTs, taxonomies and ACF groups (WordPress).
- QA report and the ACF field mapping (Chapter 33 §5).
- Known issues. Licence and renewal inventory (for example ACF Pro, plugins, domain, hosting, SSL).
- Support and maintenance responsibility.
- Secure credential transfer instructions. Credentials travel only through an approved secure channel, never inside Markdown or Git.

## Final handover checklist

- [ ] Project overview accurate. Stack and versions recorded.
- [ ] Repository structure documented. Local setup works.
- [ ] Theme and plugin architecture documented.
- [ ] CPTs, taxonomies, ACF groups documented (WordPress).
- [ ] Admin editing guide matches the real interface.
- [ ] Integrations documented without secrets.
- [ ] Deployment steps verified. Backup and recovery instructions exist.
- [ ] QA report attached or referenced. Known issues disclosed.
- [ ] Licence responsibilities clear. Secure credential transfer arranged.
- [ ] Project knowledge graph (Graphify) reflects the verified architecture.

**Handover is complete when** a competent developer can understand the architecture, set up the project, deploy a change, verify the result and recover the site using only the supplied documentation, without undocumented credentials and without relying on the original developer's memory.
