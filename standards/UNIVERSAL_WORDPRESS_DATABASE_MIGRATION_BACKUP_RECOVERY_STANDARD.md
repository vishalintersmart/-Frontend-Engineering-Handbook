# Universal WordPress Database, Migration, Backup & Recovery Standard

**Document type:** Reusable WordPress database and recovery engineering standard  
**Applies to:** WordPress websites, custom themes and plugins, ACF Pro, WooCommerce and WordPress hosting environments  
**Purpose:** Protect website data, perform safe migrations, maintain reliable backups and recover websites predictably after failures.

---

## 1. Objective

A WordPress website contains more than theme files and images. Its database stores pages, posts, settings, users, menus, metadata, plugin configuration, ACF values, orders and other critical information.

This standard defines how to:

- Understand WordPress data and database dependencies.
- Back up files and databases safely.
- Migrate websites between domains, servers and hosting providers.
- Preserve URLs, serialized data and relationships.
- Validate migrated content and functionality.
- Restore a website after an incident.
- Protect credentials and personal information.
- Document migration and recovery evidence.

A migration is not complete merely because the homepage loads. A recovery is not complete merely because WordPress displays the login page.

---

## 2. Understand the WordPress data model

Before migrating or changing a database, identify the data involved.

Common WordPress database tables include:

- `wp_posts`
- `wp_postmeta`
- `wp_options`
- `wp_users`
- `wp_usermeta`
- `wp_terms`
- `wp_term_taxonomy`
- `wp_term_relationships`
- `wp_comments`
- `wp_commentmeta`
- Plugin-specific tables
- WooCommerce tables, depending on version and storage configuration

The table prefix may not be `wp_`. Never assume it.

Identify:

- Database name and table prefix.
- Database engine and version.
- Character set and collation.
- WordPress table ownership.
- Custom plugin tables.
- Custom post types and taxonomies.
- ACF field definitions and stored values.
- User and role data.
- Scheduled tasks and external integrations.
- Files stored outside the normal uploads directory.

Do not delete or modify tables based only on their names. Determine which component owns them and whether they contain required data.

---

## 3. Pre-migration discovery

Before beginning a migration, document:

### Website environment

- Current domain and destination domain.
- Current hosting provider and destination host.
- WordPress version.
- PHP version.
- Database engine and version.
- Active theme and child theme.
- Active and inactive plugins.
- Must-use plugins.
- WordPress table prefix.
- Uploads directory and custom file locations.
- Cache and CDN configuration.
- SMTP and email configuration.
- Cron jobs and scheduled tasks.
- DNS and SSL requirements.

### Functional dependencies

Identify:

- Forms and form entries.
- ACF field groups and content.
- Menus and navigation.
- Custom post types.
- Search and archive pages.
- WooCommerce products, orders and customer data, if applicable.
- User accounts and permissions.
- Payment and booking integrations.
- External API connections.
- Redirects and SEO metadata.
- Analytics and tracking.
- Webhooks and scheduled integrations.

Record what must be preserved and what is intentionally being changed.

---

## 4. Backup strategy

A useful backup must be restorable.

For a complete WordPress backup, consider:

1. Database export.
2. WordPress core files, or a documented clean-core replacement strategy.
3. `wp-content/themes`.
4. `wp-content/plugins`.
5. `wp-content/mu-plugins`, if present.
6. `wp-content/uploads`.
7. Custom files outside standard WordPress directories.
8. Relevant configuration and deployment information.
9. Web server rules and redirect configuration.
10. DNS, SSL and external service configuration records where needed.

Do not assume that a database-only backup is sufficient. Do not assume that a file-only backup preserves content.

### Backup requirements

- Use a consistent backup method.
- Record backup date and environment.
- Keep backups outside the public web root.
- Restrict access to backup files.
- Encrypt backups containing sensitive data where practical.
- Retain backups according to an approved policy.
- Avoid placing backups in public Git repositories.
- Verify that backup files are complete.
- Perform periodic restore tests.
- Record the exact restore procedure.

A backup that has never been restored in a test environment is not a verified recovery solution.

---

## 5. Backup timing and consistency

Create a backup before:

- WordPress core updates.
- Major plugin or theme updates.
- Database schema changes.
- Domain or hosting migration.
- Large content imports.
- ACF field restructuring.
- WooCommerce changes.
- Bulk URL replacements.
- Destructive database cleanup.
- Production deployments that alter data.

For sites with frequent submissions, orders or user activity, coordinate the backup and migration window to minimize data loss.

A database export taken while data is actively changing may not represent the exact same moment as a separate file backup. Use a consistent snapshot or maintenance window where the hosting environment supports it.

For WooCommerce and other transactional sites, plan for new orders and updates created during migration. Avoid overwriting destination data with an older database snapshot.

---

## 6. Database export

Use a reliable database export method appropriate to the hosting environment.

Possible methods:

- Hosting control panel database tools.
- phpMyAdmin export.
- WP-CLI database export.
- MySQL/MariaDB command-line tools.
- Approved backup plugins.

Before export:

- Confirm the correct database.
- Confirm the table prefix.
- Check available disk space.
- Check database size and timeout constraints.
- Confirm the backup destination is private.
- Ensure the export includes all required tables and routines if relevant.

After export:

- Confirm the file exists and is non-empty.
- Check the export completed without errors.
- Confirm expected tables are present.
- Record file size and timestamp.
- Protect the export as sensitive data.

Example WP-CLI command:

```bash
wp db export /secure-backup/site-database.sql
```

The path is illustrative. Use a private directory outside public web access and confirm permissions.

---

## 7. Database import

Before importing:

- Confirm the destination database.
- Confirm the destination table prefix and configuration.
- Back up any existing destination data.
- Confirm the import will not overwrite unrelated websites or databases.
- Confirm adequate disk space and execution limits.
- Check database and PHP compatibility.

After importing:

- Confirm expected tables exist.
- Check table prefixes.
- Check row counts for important content tables where practical.
- Verify users and roles.
- Verify posts, pages and metadata.
- Verify plugin-specific data.
- Check database errors.
- Run WordPress health checks.

Never import a production database into an existing live site without understanding whether destination data will be replaced.

---

## 8. Domain and URL migration

When changing domains, update URLs safely.

Common values include:

- `home`
- `siteurl`
- Content links.
- Image and media URLs.
- Menu links.
- Widget settings.
- ACF field values.
- Serialized plugin and theme settings.
- Custom database values.

Do not perform a naive global SQL string replacement. WordPress and plugins may store serialized PHP data whose lengths must remain valid.

Use WordPress-aware tools such as WP-CLI search-replace or an established migration tool that correctly handles serialized data.

Example:

```bash
wp search-replace 'https://old.example.com' 'https://new.example.com' --dry-run
```

Review the dry-run output before running the real operation.

Then execute the approved replacement:

```bash
wp search-replace 'https://old.example.com' 'https://new.example.com'
```

These commands are examples. Verify the target database, URL variants, multisite requirements and tool availability before execution.

### URL replacement precautions

- Back up the database first.
- Include relevant protocol variants where necessary.
- Check `http` and `https` values.
- Check `www` and non-`www` variants.
- Avoid replacing unrelated domains.
- Exclude tables only when there is a documented reason.
- Review dry-run results.
- Confirm serialized values remain valid.
- Check ACF, builder and plugin data after replacement.

---

## 9. Hosting and server migration

When moving between hosting providers, compare:

- PHP version and extensions.
- Database engine and version.
- Web server type and rewrite behavior.
- File permissions and ownership.
- PHP memory and upload limits.
- Execution and request timeouts.
- Cron support.
- SSH and WP-CLI availability.
- SSL certificate handling.
- Cache and CDN configuration.
- SMTP outbound restrictions.
- Firewall and security rules.
- Storage and inode limits.

Do not assume that a site will behave identically on a different hosting stack.

Verify `wp-config.php` database settings and environment-specific values. Do not copy production secrets into public repositories or shared documentation.

---

## 10. File migration and integrity

Transfer the required WordPress files using an appropriate secure method.

Check:

- Theme files.
- Child theme files.
- Plugin files.
- Must-use plugins.
- Uploads and media.
- Custom fonts and icons.
- Custom scripts and styles.
- Generated CSS or builder assets.
- Custom certificates or integration files, if applicable.
- `.htaccess` or server configuration where relevant.

Preserve filenames and directory structure unless the migration plan explicitly changes them.

Use checksums or file counts for important transfers where practical.

Do not copy temporary caches, session files or unnecessary backup archives into the production site.

Do not overwrite destination files without understanding whether they contain newer changes.

---

## 11. ACF Pro and custom content migration

For ACF-based websites, verify both field definitions and field values.

Check:

- Field groups.
- Field keys and names.
- Location rules.
- Repeater rows.
- Flexible Content layouts.
- Group fields.
- Relationship and Post Object fields.
- Image and Gallery references.
- Link fields.
- Options page values.
- Conditional logic.
- Field group registration method.

If field groups are registered in PHP or JSON, verify their loading and synchronization behavior.

After migration:

- Open representative pages in the admin.
- Confirm fields display correctly.
- Confirm existing values are populated.
- Edit and save test content.
- Confirm frontend output changes.
- Test empty and populated repeater states.
- Verify media references.
- Check for missing field definitions or duplicate groups.

Do not recreate field groups blindly if their definitions already exist. Avoid changing field keys without a migration plan because stored values may depend on them.

---

## 12. Serialized data and plugin-specific storage

WordPress plugins may store structured data in serialized PHP values or custom formats.

Requirements:

- Use serialization-aware migration tools.
- Do not manually edit serialized strings.
- Do not run broad SQL replacements on unknown plugin data.
- Identify plugin-specific migration requirements.
- Check page builder and theme option storage.
- Check widgets and menus.
- Check ACF and custom metadata.
- Verify custom tables and indexes.

If a plugin provides an official export/import or migration tool, review it and test it in staging before use.

---

## 13. WordPress configuration after migration

Review:

- `DB_NAME`
- `DB_USER`
- `DB_PASSWORD`
- `DB_HOST`
- `$table_prefix`
- `WP_HOME` and `WP_SITEURL`, if defined.
- Debug configuration.
- Memory limits.
- Cache configuration.
- Salts and authentication keys.
- Environment-specific constants.
- File permissions.
- Upload paths.

Do not expose `wp-config.php` or its contents.

Use production-appropriate debug settings. Detailed errors should be logged securely, not displayed to public visitors.

Regenerate authentication salts when required by the security or migration plan. This may invalidate existing login sessions and should be communicated.

---

## 14. DNS, SSL and domain cutover

Before switching a live domain:

1. Confirm the destination website is ready.
2. Verify the destination server and virtual host.
3. Confirm SSL certificate availability.
4. Test the site using a staging hostname or controlled hosts-file method where possible.
5. Review DNS records.
6. Coordinate the cutover window.
7. Lower DNS TTL in advance where appropriate.
8. Switch the required records.
9. Verify HTTPS and canonical redirects.
10. Monitor propagation and service behavior.

Check:

- A and AAAA records.
- CNAME records.
- MX records.
- SPF, DKIM and DMARC records.
- Required verification records.
- CDN/proxy settings.
- Redirects from old domains.

Do not delete mail-related DNS records when moving website hosting. Website hosting and email hosting may be separate services.

---

## 15. Cache and generated assets

After migration, clear or rebuild relevant caches:

- WordPress page cache.
- Object cache.
- Server cache.
- CDN cache.
- Browser cache where appropriate.
- Minified CSS and JavaScript.
- Page builder generated CSS.
- Theme-generated assets.
- Image optimization caches.

Then verify:

- The current design appears.
- Old domain assets are not referenced.
- No stale redirects remain.
- CSS and JS files load successfully.
- Images and fonts are available.
- Logged-in and logged-out behavior is correct.

Do not disable every optimization permanently to solve a cache issue. Identify the actual conflict and apply a targeted correction.

---

## 16. Post-migration functional verification

Test the entire site, not only the homepage.

### Content and media

- [ ] Homepage.
- [ ] All important pages.
- [ ] Posts and archives.
- [ ] Custom post types.
- [ ] Menus and navigation.
- [ ] Footer links.
- [ ] Images and galleries.
- [ ] Downloads and documents.
- [ ] Embedded media.
- [ ] ACF fields and repeaters.

### Functional workflows

- [ ] Forms submit correctly.
- [ ] SMTP delivery is verified.
- [ ] Search works.
- [ ] Login and logout work.
- [ ] Password reset works.
- [ ] User permissions remain correct.
- [ ] Booking/payment workflows work, if applicable.
- [ ] API integrations work.
- [ ] Scheduled tasks execute.
- [ ] Redirects work.
- [ ] 404 page works.

### Technical checks

- [ ] HTTPS works.
- [ ] No mixed content.
- [ ] No broken internal links.
- [ ] No missing assets.
- [ ] No PHP fatal errors.
- [ ] No critical browser console errors.
- [ ] Sitemap and robots.txt are correct.
- [ ] Canonical URLs are correct.
- [ ] Search engine visibility setting is correct.
- [ ] Caching and performance are checked.

---

## 17. WooCommerce and transactional data

For WooCommerce or another transactional WordPress installation, use a migration plan specific to live transaction data.

Identify:

- Products and variations.
- Orders and order items.
- Customers and user accounts.
- Coupons.
- Tax and shipping settings.
- Payment gateway configuration.
- Webhooks.
- Subscription data, if used.
- Refunds and order status history.
- HPOS configuration, if enabled.

Do not replace a live destination database with an older source snapshot if new orders or customer activity have occurred.

Plan a controlled maintenance window or a migration method that accounts for ongoing transactions. Verify payment gateways in test mode where possible and never use real customer payment data for testing.

---

## 18. Recovery objectives and incident planning

Define recovery expectations before an incident.

- **RPO (Recovery Point Objective):** Maximum acceptable data loss measured in time.
- **RTO (Recovery Time Objective):** Target time to restore service.

These values should be agreed with the website owner based on business impact. Do not invent targets.

Identify:

- Critical website routes.
- Critical data and forms.
- Transactional workflows.
- Responsible recovery contacts.
- Backup locations.
- Hosting provider contacts.
- DNS access ownership.
- Required credentials and secure access procedure.
- Rollback decision authority.

Store recovery procedures securely, but never put raw passwords or API secrets into the recovery document.

---

## 19. Recovery procedure

When a site is unavailable or data is damaged:

1. Confirm the incident and affected environment.
2. Record the start time and symptoms.
3. Identify recent deployments, updates or configuration changes.
4. Prevent further destructive operations.
5. Determine whether the issue is files, database, DNS, SSL, hosting or an external dependency.
6. Select a known-good backup.
7. Confirm backup timestamp and integrity.
8. Confirm the intended restore target.
9. Preserve a copy of the current failed state for investigation where appropriate.
10. Restore files and database using the approved procedure.
11. Reapply only required environment-specific configuration.
12. Verify file permissions and ownership.
13. Clear relevant caches.
14. Run critical functional tests.
15. Confirm forms, email and integrations.
16. Confirm DNS and SSL behavior.
17. Monitor logs and site health.
18. Record data loss, recovery time and unresolved issues.

Never restore a backup over production without confirming the target and understanding which newer data may be lost.

---

## 20. Rollback and data reconciliation

A rollback can restore service but may remove data created after the backup.

Before rollback, identify:

- New form submissions.
- New user registrations.
- New comments.
- New orders and payments.
- Content edits.
- Uploaded files.
- External system updates.

Where necessary, reconcile or re-import legitimate new data using a controlled process.

Do not copy entire database tables from one environment into another without checking relationships, IDs, metadata and plugin-specific dependencies.

Record any unrecovered data and communicate it to the responsible owner.

---

## 21. Multisite considerations

For WordPress Multisite:

- Identify the network and all subsites.
- Understand shared and per-site tables.
- Check network-activated plugins.
- Check site-specific themes and settings.
- Review domain mapping.
- Review network users and permissions.
- Verify upload paths and media.
- Use migration tools that explicitly support Multisite.
- Test each affected subsite after migration.

Do not treat a Multisite database as a standard single-site database.

---

## 22. Privacy and backup security

Database exports and backups may contain:

- User information.
- Password hashes.
- Email addresses.
- Form submissions.
- Customer and order information.
- Authentication tokens.
- API configuration.
- Private content.

Protect them accordingly:

- Store backups privately.
- Encrypt sensitive archives where practical.
- Restrict access.
- Use secure transfer methods.
- Set retention and deletion policies.
- Avoid public backup URLs.
- Avoid sharing database dumps in chat or tickets unless necessary and approved.
- Never commit database dumps or secrets to Git.

Use sanitized data for development and QA whenever possible.

---

## 23. Migration and recovery test report

### Environment

- Project:
- Source domain:
- Destination domain:
- Source host:
- Destination host:
- WordPress version:
- PHP version:
- Database version:
- Migration date:
- Operator:

### Backup details

- Database backup:
- File backup:
- Backup timestamp:
- Backup size:
- Integrity verification:
- Restore test status:

### Migration verification

| Test ID | Test | Expected result | Actual result | Status |
|---|---|---|---|---|
| MIG-001 | Database import | All required tables available | | |
| MIG-002 | WordPress admin login | Successful | | |
| MIG-003 | Homepage | Correct content and design | | |
| MIG-004 | Internal URLs | Correct destination domain | | |
| MIG-005 | Media library | Images and files available | | |
| MIG-006 | ACF content | Fields and values preserved | | |
| MIG-007 | Forms | Submission works | | |
| MIG-008 | SMTP | Test email received | | |
| MIG-009 | SSL | HTTPS valid | | |
| MIG-010 | Redirects | Expected redirects work | | |
| MIG-011 | SEO | Sitemap and canonical URLs correct | | |
| MIG-012 | Logs | No critical errors | | |
| MIG-013 | Responsive | Supported layouts work | | |
| MIG-014 | Backup restore | Restore procedure verified | | |

Status values: `PASS`, `FAIL`, `BLOCKED`, `N/A`.

### Final summary

- Migration status:
- Data integrity status:
- Functional verification status:
- Outstanding defects:
- Known limitations:
- Rollback readiness:
- Data loss or reconciliation required:
- Final approval:

---

## 24. Claude Code execution instructions

When asked to migrate, back up, restore or troubleshoot a WordPress database:

1. Read the project's `CLAUDE.md` and relevant WordPress, deployment, QA and security standards.
2. Query Graphify for hosting architecture, database configuration references, migration history, backup locations and known dependencies.
3. Inspect the actual environment before running commands.
4. Confirm the exact source and destination.
5. Identify the correct database and table prefix.
6. Check whether the site is single-site or Multisite.
7. Inventory plugins, themes, ACF, custom tables and transactional data.
8. Create or verify a backup before any destructive operation.
9. Use serialization-aware WordPress migration tools for URL replacement.
10. Never expose or store credentials in code, logs, Graphify or documentation.
11. Do not run destructive SQL or overwrite production without explicit approval.
12. Use dry-run options where available.
13. Test migration and recovery procedures in staging where practical.
14. Verify the full website and critical workflows after migration.
15. Report exact commands, affected files/tables, results and limitations.
16. Update Graphify with verified architecture and migration decisions, but never include secret values.

If the target, database, backup or expected data-loss impact is unclear, stop and ask for confirmation before proceeding.

---

## 25. Definition of done

A WordPress migration or recovery is complete only when:

- Source and destination environments are documented.
- Required files and database data are preserved.
- Backup integrity is verified.
- URL replacement is serialization-safe.
- WordPress configuration is correct.
- ACF and plugin-specific data remain intact.
- Admin access and permissions work.
- Critical frontend and backend workflows pass.
- Forms, email and integrations are verified.
- HTTPS, redirects and DNS are correct.
- Logs contain no unresolved critical errors.
- Data loss and reconciliation are documented.
- Recovery and rollback limitations are disclosed.
- Graphify and project documentation are updated with verified facts.

**Core principle:** A successful WordPress migration preserves data, relationships, functionality and operational control—not just files and a database import.
