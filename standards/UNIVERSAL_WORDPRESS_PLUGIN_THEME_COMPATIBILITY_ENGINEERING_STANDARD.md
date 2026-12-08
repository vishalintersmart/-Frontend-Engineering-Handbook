# WordPress Plugin, Theme & Compatibility Engineering Standard

**Document type:** Reusable WordPress engineering standard  
**Applies to:** Custom WordPress themes, child themes, plugins, page builders, ACF Pro, WooCommerce and third-party WordPress extensions  
**Purpose:** Build maintainable WordPress websites while preventing plugin conflicts, theme regressions, security weaknesses and avoidable performance problems.

---

## 1. Objective

A WordPress website must remain stable, secure, maintainable and editable as its theme, plugins, content and hosting environment evolve.

This standard defines how Claude Code and developers should:

- Inspect an existing WordPress installation before making changes.
- Select and evaluate plugins.
- Structure custom themes and custom functionality.
- Use WordPress APIs, hooks and filters correctly.
- Avoid plugin and theme conflicts.
- Manage updates and compatibility.
- Protect the database, files and production environment.
- Test changes before deployment.
- Document exceptions and maintenance requirements.

Do not install a plugin simply because it provides a convenient feature. First determine whether the feature already exists in WordPress, the active theme, an installed plugin or the project's custom code.

---

## 2. Inspect before changing anything

Before development, inspect the current WordPress environment.

Identify:

- WordPress version.
- PHP version.
- Database engine and version where accessible.
- Active theme and child theme.
- Installed and active plugins.
- Must-use plugins.
- Page builder, if present.
- Custom post types and taxonomies.
- Custom fields and field groups.
- WooCommerce or other major extensions.
- Cache and optimization layers.
- Security and backup tools.
- SMTP and form plugins.
- Hosting restrictions.
- Current errors and known issues.

Inspect the codebase and configuration before proposing replacements.

Do not deactivate, delete, replace or update existing components without understanding their purpose and checking the project's approval requirements.

---

## 3. Plugin selection principles

Choose plugins based on actual project requirements.

Evaluate:

- Does the plugin solve a necessary requirement?
- Is the feature already available?
- Is the plugin actively maintained?
- Is it compatible with the required WordPress and PHP versions?
- Is its codebase and publisher reasonably trustworthy?
- Does it have a clear update and support history?
- Does it introduce unnecessary frontend assets?
- Does it create duplicate functionality?
- Does it store data in a portable and understandable way?
- Does it provide appropriate access controls?
- Does it support the required accessibility and responsive behavior?
- Does it create vendor lock-in or migration difficulty?
- Is a paid license required for essential functionality?

Prefer established, maintained plugins with a clear purpose.

Do not install multiple plugins that perform the same function unless there is a documented reason.

Do not use nulled, pirated or modified premium plugin packages from untrusted sources.

---

## 4. Plugin inventory and ownership

Maintain a plugin inventory.

| Plugin | Purpose | Criticality | Data owned | License | Update approach |
|---|---|---|---|---|---|
| Example form plugin | Contact forms | High | Form entries | Verify | Staging first |
| Example SEO plugin | SEO metadata | Medium | SEO settings | Verify | Controlled update |
| Example cache plugin | Caching | High | Cache configuration | Verify | Clear and retest |
| ACF Pro | Structured content | High | Field definitions and values | Verify | Backup and regression test |

For each installed plugin, record:

- Plugin name and slug.
- Version.
- Active/inactive status.
- Business purpose.
- Pages and features that depend on it.
- Data it creates or modifies.
- License owner and renewal requirement.
- Known conflicts.
- Update and rollback plan.

Never assume an inactive plugin is unused. Check whether it contains data or is required for a planned workflow before removal.

---

## 5. Plugin installation and configuration

Before installation:

1. Confirm the requirement.
2. Search the existing codebase and plugin list for an existing solution.
3. Check compatibility and maintenance status.
4. Review permissions and data handling.
5. Confirm licensing and source authenticity.
6. Check whether it loads assets site-wide.
7. Test in a staging or local environment.
8. Record configuration and dependencies.

After installation:

- Configure only required features.
- Remove demo content and unused modules.
- Disable redundant functionality.
- Check generated database tables and scheduled tasks.
- Check frontend asset loading.
- Verify admin permissions.
- Test the affected pages and workflows.
- Update the plugin inventory.

Do not install a plugin directly on production merely to experiment.

---

## 6. Theme architecture

Use a theme architecture appropriate to the project.

### Custom theme

A custom theme should have clear separation between:

- Theme setup.
- Asset registration and enqueueing.
- Template files.
- Template parts.
- Navigation.
- Customizer or theme settings, if used.
- ACF integration, where applicable.
- Theme-specific presentation logic.

Follow WordPress template hierarchy and coding conventions.

### Child theme

Use a child theme when extending a parent theme is appropriate.

- Keep custom changes in the child theme.
- Avoid editing parent theme files directly.
- Verify parent theme update compatibility.
- Avoid duplicating large amounts of parent code.
- Document overridden templates and hooks.

### Theme responsibilities

Themes should primarily control presentation.

Do not place essential business logic, data migrations or functionality that must survive a theme change inside presentation-only theme files. Put reusable site functionality in a suitable custom plugin or established functionality layer.

---

## 7. Custom functionality and plugin architecture

When custom functionality is required, decide whether it belongs in:

- The theme.
- A child theme.
- A site-specific custom plugin.
- A reusable custom plugin.
- A mu-plugin, where justified.

Prefer a site-specific custom plugin for functionality that must remain active if the theme changes.

Examples:

- Custom post types and taxonomies.
- Custom REST API endpoints.
- Business rules.
- Data processing.
- Custom integrations.
- Scheduled tasks.
- Custom permissions and roles, when explicitly approved.

Keep responsibilities separated. Avoid turning `functions.php` into an unstructured application containing unrelated features.

Use namespaced classes or uniquely prefixed functions to reduce naming collisions.

---

## 8. WordPress hooks and filters

Use WordPress actions and filters rather than editing WordPress core or plugin vendor files.

Understand:

- Hook name.
- Callback.
- Priority.
- Accepted arguments.
- Execution timing.
- Whether the callback is registered conditionally.
- Whether another plugin uses the same hook.

Use the correct hook for the task.

Examples include:

- `after_setup_theme`
- `init`
- `wp_enqueue_scripts`
- `admin_enqueue_scripts`
- `template_redirect`
- `save_post`
- `pre_get_posts`
- `rest_api_init`
- `wp_head`
- `wp_footer`

Do not add arbitrary code to a hook without understanding its lifecycle and side effects.

Remove or adjust callbacks carefully. Do not broadly remove plugin actions to hide a conflict without confirming the impact.

---

## 9. WordPress coding and API standards

Use WordPress APIs where appropriate.

Examples:

- `wp_enqueue_script()` and `wp_enqueue_style()`
- `register_post_type()` and `register_taxonomy()`
- `add_theme_support()`
- `register_nav_menus()`
- `get_template_part()`
- `wp_get_attachment_image()`
- `get_field()` and `the_field()` when using ACF
- `wp_nonce_field()` and `check_admin_referer()`
- `current_user_can()`
- `sanitize_text_field()`
- `sanitize_email()`
- `esc_html()`
- `esc_attr()`
- `esc_url()`
- `$wpdb->prepare()`

Use the appropriate API for the context.

### Security requirements

- Validate all untrusted input.
- Sanitize data before storage according to its intended type.
- Escape output at the point of rendering.
- Use nonces for request intent verification where appropriate.
- Check user capabilities before privileged operations.
- Use prepared database queries.
- Restrict file operations and uploads.
- Avoid exposing internal errors to public visitors.
- Never hardcode secrets in theme or plugin source.

A nonce is not a substitute for authorization. Always check capabilities for privileged actions.

---

## 10. Plugin and theme conflict prevention

Conflicts may arise from:

- Duplicate JavaScript libraries.
- Duplicate CSS frameworks.
- Global CSS selectors.
- Repeated script initialization.
- Conflicting hooks.
- Duplicate shortcodes or blocks.
- Competing cache/minification systems.
- Multiple SEO or SMTP plugins.
- Duplicate form handlers.
- Overridden templates.
- Incompatible PHP or WordPress APIs.

When a conflict appears:

1. Reproduce the issue.
2. Record the affected page and workflow.
3. Inspect browser console and network errors.
4. Inspect PHP and WordPress logs.
5. Identify the relevant plugin/theme code.
6. Use a staging environment to isolate the conflict.
7. Disable components one at a time only in the controlled environment.
8. Confirm the root cause.
9. Implement the smallest maintainable fix.
10. Test the original workflow and related pages.
11. Document the conflict and resolution.

Do not randomly deactivate production plugins or edit vendor files.

---

## 11. CSS and JavaScript isolation

Prevent custom styles and scripts from unintentionally affecting other components.

- Use project-specific class prefixes or component-scoped selectors.
- Avoid broad selectors such as `section`, `article`, `button` or `input` for complex global styling.
- Avoid unnecessary `!important`.
- Enqueue assets only where needed.
- Use unique script handles.
- Declare dependencies correctly.
- Avoid loading multiple versions of the same library.
- Avoid inline scripts for large functionality.
- Initialize scripts safely when content is dynamically rendered.
- Prevent duplicate event listeners and repeated initialization.
- Ensure scripts fail gracefully if optional elements are absent.

If the project uses GSAP, Swiper, Lenis or another animation library, inspect existing versions and initialization before adding another copy.

---

## 12. ACF Pro compatibility

When ACF Pro is used:

- Verify the installed version and license status.
- Confirm field groups and location rules.
- Use appropriate field types.
- Keep field names stable and meaningful.
- Avoid duplicate field names that cause ambiguous data.
- Use conditional logic where it improves editing.
- Use repeaters and flexible content only where justified.
- Validate and escape frontend output.
- Test empty, missing and populated values.
- Test add, edit, reorder and delete workflows.
- Ensure content changes appear on the frontend.
- Document field group ownership and dependencies.

For HTML-to-WordPress conversion, follow the dedicated HTML-to-WordPress Conversion & ACF Pro Engineering Standard. Do not replace an ACF Pro requirement with ACF Free or a generic editor without explicit approval.

---

## 13. Page builders and editor compatibility

If a page builder is already part of the project:

- Identify which pages and templates depend on it.
- Check whether custom theme templates override builder output.
- Verify responsive settings and global styles.
- Check builder-generated CSS and JavaScript.
- Test editing, saving, preview and publishing.
- Avoid introducing a second builder without a migration plan.
- Do not migrate content automatically without validating the result.

If no page builder is required, do not add one merely for convenience.

For custom-designed websites, prefer an editing architecture that exposes the intended content fields without sacrificing the approved frontend design.

---

## 14. WordPress and PHP version compatibility

Before updates or development:

- Confirm the supported WordPress version.
- Confirm the PHP version.
- Check plugin and theme compatibility.
- Check deprecated PHP functions.
- Check PHP extensions required by dependencies.
- Review database compatibility.
- Check hosting restrictions.
- Run syntax and build checks.

Do not change PHP or WordPress versions on production without a backup, compatibility assessment and rollback plan.

Test upgrades in staging before production.

---

## 15. Database and data integrity

Plugins and themes may create or modify:

- Options.
- Post metadata.
- Custom post types.
- Taxonomies.
- Custom database tables.
- Scheduled events.
- Transients.
- User metadata.

Before changing or removing a component:

- Identify the data it owns.
- Determine whether uninstalling removes data.
- Back up relevant data.
- Check migration requirements.
- Verify relationships and references.
- Test the migration in staging.
- Confirm rollback options.

Do not run destructive SQL or database cleanup based on assumptions.

Do not delete plugin tables, options or metadata merely because a plugin is inactive.

---

## 16. Plugin and theme updates

Updates can introduce security fixes, compatibility improvements and regressions.

### Before updating

- Review the update notes.
- Check compatibility requirements.
- Identify affected features and pages.
- Back up files and database.
- Confirm a tested restore path.
- Record current versions.
- Update staging first for important production sites.

### After updating

- Check frontend pages.
- Check WordPress admin.
- Check forms and email delivery.
- Check ACF fields and repeaters.
- Check navigation and menus.
- Check custom post types.
- Check checkout and payment workflows if present.
- Check console and PHP logs.
- Clear relevant caches.
- Run regression tests.

Do not update every plugin blindly in one production operation when the site is business-critical.

---

## 17. Performance considerations

Every plugin adds potential cost.

Check:

- Frontend CSS and JavaScript payload.
- Assets loaded on pages that do not use the plugin.
- Database queries.
- External API requests.
- Scheduled tasks.
- Admin performance.
- Cache compatibility.
- Image optimization.
- Duplicate libraries.
- Render-blocking resources.
- Unnecessary global scripts.

Avoid overlapping optimization systems that minify, combine or defer the same assets in conflicting ways.

Measure before and after changes. Do not claim a performance improvement without test evidence.

---

## 18. Security and access control

Review:

- Plugin source and update history.
- Admin capability requirements.
- REST API permissions.
- AJAX action permissions.
- Nonce checks.
- File upload restrictions.
- Shortcode and block output escaping.
- Database query safety.
- External request validation.
- Unnecessary public endpoints.
- Default accounts and sample content.
- Vulnerability notices relevant to installed versions.

Use least-privilege access.

Do not give editors administrator access merely to make one plugin feature available. Use the appropriate capabilities and role configuration.

Never store credentials in Git, Graphify, screenshots, documentation or frontend assets. Use secure environment configuration or a secrets manager.

---

## 19. Staging, deployment and rollback

For production websites:

1. Create a verified backup.
2. Confirm the staging environment reflects production sufficiently.
3. Apply theme/plugin changes in staging.
4. Test critical workflows.
5. Review logs.
6. Obtain approval where required.
7. Deploy using the project's established process.
8. Verify the live site.
9. Monitor errors and key workflows.
10. Retain a practical rollback path.

Do not overwrite production files or databases without explicit authorization and a recovery plan.

For cPanel or shared hosting, account for file permissions, PHP configuration, caching, cron jobs and hosting-specific restrictions.

---

## 20. Plugin/theme regression checklist

After a relevant change, test:

- [ ] Homepage.
- [ ] All affected page templates.
- [ ] Header and footer.
- [ ] Desktop navigation.
- [ ] Mobile navigation.
- [ ] Custom post types.
- [ ] ACF field groups.
- [ ] Repeater and flexible content fields.
- [ ] Forms and SMTP.
- [ ] Search and archives.
- [ ] Media and image rendering.
- [ ] User login and permissions, if applicable.
- [ ] WooCommerce workflows, if installed.
- [ ] Third-party integrations.
- [ ] Browser console.
- [ ] PHP/server logs.
- [ ] Responsive layouts.
- [ ] SEO metadata and sitemap.
- [ ] Cache behavior.
- [ ] 404 page.
- [ ] Admin editing and saving.

Mark tests as `PASS`, `FAIL`, `BLOCKED` or `N/A`. Do not mark an item as passed if it was not tested.

---

## 21. Troubleshooting workflow

When the website breaks after a plugin, theme or core change:

1. Record the exact time and change.
2. Capture the error and affected URL.
3. Check PHP, WordPress and browser logs.
4. Confirm whether the issue affects frontend, admin or both.
5. Check recent plugin/theme/core updates.
6. Reproduce in staging.
7. Isolate the likely component without disrupting production.
8. Confirm the root cause.
9. Apply a controlled fix or rollback.
10. Run regression tests.
11. Document the root cause and prevention.

Do not hide fatal errors by disabling error reporting. Configure logging safely and keep detailed errors away from public visitors.

---

## 22. Claude Code execution instructions

When asked to modify or troubleshoot a WordPress project:

1. Read the project's `CLAUDE.md` and relevant standards.
2. Query Graphify for theme architecture, plugin inventory, custom functionality, known conflicts and previous decisions.
3. Inspect the actual WordPress version, PHP requirements, active theme and plugins.
4. Inspect the relevant code before editing.
5. Determine whether the feature belongs in the theme, child theme, custom plugin or existing plugin.
6. Prefer existing approved dependencies over adding new ones.
7. Do not edit WordPress core or vendor plugin files.
8. Preserve approved page design, content and functionality outside the requested scope.
9. Use WordPress APIs, security controls and coding conventions.
10. Keep credentials out of source files and project memory.
11. Make the smallest maintainable change.
12. Test the affected workflow and relevant regression areas.
13. Report files changed, plugin/theme dependencies, test evidence and limitations.
14. Update Graphify with verified architectural changes and decisions.

If the environment is production and a proposed operation could affect availability, data or configuration, stop and request approval before performing it.

---

## 23. Change report template

For each significant theme or plugin change, record:

### Change details

- Project:
- Environment:
- Date:
- Developer:
- Plugin/theme:
- Previous version:
- New version:
- Reason for change:

### Impact assessment

- Affected pages:
- Affected functionality:
- Data affected:
- Dependencies:
- Security considerations:
- Performance considerations:

### Verification

| Test | Result | Evidence/notes |
|---|---|---|
| Frontend rendering | | |
| Admin editing | | |
| Forms and email | | |
| Responsive behavior | | |
| Browser console | | |
| PHP/server logs | | |
| Regression tests | | |
| Rollback readiness | | |

### Final status

- `PASS`
- `PASS WITH ISSUES`
- `FAIL`
- `BLOCKED`

List unresolved issues and any manual steps still required.

---

## 24. Definition of done

A WordPress plugin or theme change is complete only when:

- The purpose and ownership of the component are documented.
- Compatibility with the project environment is checked.
- No unnecessary duplicate dependency has been introduced.
- WordPress APIs and security controls are used correctly.
- Custom code is isolated and maintainable.
- Existing data and workflows remain intact.
- Affected frontend and admin workflows are tested.
- Responsive and browser behavior is verified.
- Performance and security impact are reviewed.
- Deployment and rollback requirements are addressed.
- Test evidence and limitations are recorded.
- Graphify and project documentation reflect verified changes.

**Core principle:** Treat every plugin and theme as part of the website's application architecture. Add only what the project needs, understand the data and dependencies it introduces, and verify the entire affected workflow before release.
