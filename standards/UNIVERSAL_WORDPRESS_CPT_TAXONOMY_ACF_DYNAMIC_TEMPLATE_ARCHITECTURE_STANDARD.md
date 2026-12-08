# Universal WordPress Custom Post Types, Taxonomies, ACF Pro & Dynamic Template Architecture Standard

**Document type:** Reusable WordPress content architecture and theme engineering standard  
**Applies to:** Custom WordPress themes, child themes, custom plugins, ACF Pro, custom post types, taxonomies and dynamic templates  
**Purpose:** Build structured, editable WordPress websites where content is managed through the WordPress admin and rendered consistently through maintainable templates.

---

## 1. Objective

A well-architected WordPress website separates content, structure, business logic and presentation.

This standard defines how to design and implement:

- Custom Post Types (CPTs).
- Custom Taxonomies.
- ACF Pro field groups.
- Repeater and Flexible Content structures.
- Dynamic page templates.
- Archive and single templates.
- Relationships between content types.
- Admin editing experiences.
- Content migration and prepopulation.
- Frontend rendering and validation.

The goal is to let authorized content editors manage website content without manually editing HTML, while preserving the approved frontend design.

---

## 2. Architecture principles

Follow these principles:

1. **Content belongs in WordPress data.** Avoid hardcoding content that editors are expected to change.
2. **Presentation belongs in templates.** Templates should render stored content consistently.
3. **Business logic belongs in an appropriate functionality layer.** Do not put every feature into `functions.php`.
4. **Fields should reflect the content model.** Do not create arbitrary fields without understanding how the content will be used.
5. **Keep the admin experience understandable.** Editors should see clear labels, descriptions and logical field groups.
6. **Preserve data relationships.** Related content should use structured references rather than manually typed titles or URLs when appropriate.
7. **Do not over-engineer.** Use standard WordPress features where they satisfy the requirement.
8. **Protect existing content.** Field and post-type changes require a migration plan.
9. **Keep the frontend design stable.** Changing content architecture must not silently redesign approved pages.
10. **Document the model.** Developers and editors should understand where content lives and how it is rendered.

---

## 3. Content discovery and modeling

Before creating post types or fields, inspect the complete website and identify its content entities.

Examples may include:

- Services.
- Products.
- Projects or portfolio items.
- Team members.
- Testimonials.
- Case studies.
- Events.
- Locations.
- FAQs.
- Courses.
- News or articles.

Do not create a CPT for every visual section. A section that appears on one page may simply be a page-level field group or repeater.

For each proposed content type, document:

- Business purpose.
- Whether it needs its own admin menu.
- Whether it needs an archive page.
- Whether it needs a single detail page.
- Whether it needs a public URL.
- Whether it needs search or filtering.
- Whether it has categories or other taxonomies.
- Whether entries relate to other content types.
- Whether it needs custom permissions.
- Whether it needs REST API exposure.
- Whether it needs import/export support.

Create a content model before implementation.

---

## 4. Choosing between Pages, Posts and Custom Post Types

Use built-in WordPress content types where appropriate.

### Pages

Use Pages for hierarchical, relatively fixed website content such as:

- About.
- Contact.
- Privacy Policy.
- Terms and Conditions.
- Landing pages.

### Posts

Use Posts for chronological editorial content such as:

- News.
- Articles.
- Blog updates.

### Custom Post Types

Use a CPT when the content represents a distinct entity with its own fields, admin workflow or template.

Examples:

- `service`
- `project`
- `team_member`
- `event`
- `course`
- `location`

Do not create a CPT merely to make a section appear in a separate admin menu if a normal page field group is sufficient.

---

## 5. Custom Post Type registration

Register CPTs using WordPress APIs or a maintained, approved architecture.

Define:

- Unique post type key.
- Singular and plural labels.
- Admin menu label.
- Public visibility.
- Archive behavior.
- Rewrite slug.
- Hierarchical behavior.
- Supported editor features.
- REST API exposure.
- Capability model.
- Menu position and icon, where useful.

Example:

```php
function project_register_post_type() {
    $labels = array(
        'name'          => 'Projects',
        'singular_name' => 'Project',
        'add_new_item'  => 'Add New Project',
        'edit_item'     => 'Edit Project',
    );

    register_post_type('project', array(
        'labels'        => $labels,
        'public'        => true,
        'has_archive'   => true,
        'rewrite'       => array('slug' => 'projects'),
        'show_in_rest'  => true,
        'supports'      => array('title', 'editor', 'thumbnail', 'excerpt'),
    ));
}
add_action('init', 'project_register_post_type');
```

This is an illustrative starting point. Adjust labels, capabilities, supports and visibility to the actual content model.

### Registration requirements

- Use a unique key within WordPress naming limits.
- Avoid names that conflict with core post types or other plugins.
- Use clear labels.
- Define capabilities intentionally.
- Expose the type through REST only when required.
- Confirm archive and permalink behavior.
- Test registration on fresh and existing installations.
- Keep registration in a suitable custom plugin when the content type must survive a theme change.

---

## 6. Custom Taxonomies

Use taxonomies to classify and organize content.

Examples:

- Service category.
- Project industry.
- Course category.
- Event type.
- Location region.

Decide whether the taxonomy should be:

- Hierarchical, similar to categories.
- Non-hierarchical, similar to tags.
- Publicly queryable.
- Visible in the admin.
- Available through REST.
- Associated with one or more CPTs.

Example:

```php
function project_register_taxonomies() {
    register_taxonomy('project_industry', array('project'), array(
        'labels' => array(
            'name'          => 'Industries',
            'singular_name' => 'Industry',
        ),
        'public'            => true,
        'hierarchical'      => true,
        'show_admin_column' => true,
        'show_in_rest'      => true,
        'rewrite'           => array('slug' => 'project-industry'),
    ));
}
add_action('init', 'project_register_taxonomies');
```

Do not create separate taxonomies for values that are better represented by a field or relationship. Avoid duplicate classification systems.

---

## 7. ACF Pro field architecture

Use ACF Pro to provide structured editing controls where required by the project.

Design field groups around meaningful content sections and editor tasks.

Possible field types:

- Text.
- Textarea.
- WYSIWYG Editor.
- Image.
- Gallery.
- File.
- Link.
- URL.
- Email.
- Number.
- Range.
- True/False.
- Select.
- Radio.
- Checkbox.
- Button Group.
- Date Picker.
- Date Time Picker.
- Repeater.
- Flexible Content.
- Group.
- Clone.
- Relationship.
- Post Object.
- Taxonomy.
- User.
- Google Map, where configured and justified.

Use the simplest field type that supports the actual editing requirement.

### Field naming

Use stable, descriptive field names, for example:

- `hero_title`
- `hero_description`
- `hero_image`
- `service_items`
- `project_gallery`
- `testimonial_author`
- `cta_link`

Avoid vague names such as `text1`, `image2`, `section_data` or duplicate names with different meanings.

Field names and keys are part of the data architecture. Do not rename them casually after content has been entered.

---

## 8. Field group organization

Group fields according to the editor's workflow.

Examples:

- Hero Section.
- Introduction.
- Services.
- Features.
- Gallery.
- Testimonials.
- FAQ.
- Call to Action.
- SEO and Social Metadata.

For each field, define:

- Label.
- Field name.
- Field type.
- Instructions.
- Required status.
- Default value, if appropriate.
- Validation rules.
- Conditional logic.
- Return format.
- Preview or library behavior for media.
- Location rules.
- Whether the field is used by the frontend.

Avoid extremely large field groups that are difficult to navigate. Use tabs or logical groups when appropriate.

Do not create duplicate fields for the same content unless there is a clear reason.

---

## 9. Repeater fields

Use a Repeater when editors need to manage a list of similar items.

Examples:

- Service cards.
- Feature lists.
- Team members displayed in a page section.
- FAQs.
- Testimonials.
- Pricing features.
- Logo lists.

Configure:

- Clear row labels.
- Minimum and maximum row counts where appropriate.
- Sensible subfield names.
- Required fields.
- Layout style.
- Button labels.
- Instructions.
- Conditional fields where useful.

Test:

- Zero rows.
- One row.
- Multiple rows.
- Add row.
- Edit row.
- Reorder rows.
- Delete row.
- Save and reload.
- Frontend output after each change.

The frontend must handle empty repeater data gracefully. Do not output empty wrappers or broken layouts.

---

## 10. Flexible Content fields

Use Flexible Content when editors genuinely need to assemble pages from a controlled set of section layouts.

Possible layouts:

- Hero.
- Text and image.
- Image gallery.
- Feature grid.
- Testimonials.
- FAQ.
- CTA.
- Statistics.
- Logo strip.

Each layout must have:

- A clear name.
- A defined purpose.
- A controlled field structure.
- Frontend rendering logic.
- Empty-state handling.
- Responsive behavior.
- A preview or instruction where useful.

Do not create an unlimited generic page builder if the design requires a fixed structure.

Avoid duplicating the same section layout with slightly different names.

If the approved website has a fixed page structure, use page-level field groups or a limited set of repeaters instead of unnecessary Flexible Content complexity.

---

## 11. Relationship fields and connected content

Use structured relationships when one content item depends on another.

Examples:

- A project linked to a client.
- A service linked to related projects.
- A team member linked to a department.
- An event linked to a venue.
- A course linked to instructors.

Choose between:

- Relationship.
- Post Object.
- Taxonomy.
- Explicit ID/reference field.

Define:

- Allowed post types.
- Selection filters.
- Return format.
- Minimum/maximum selections.
- Bidirectional behavior, if supported and needed.
- Deletion and missing-reference behavior.

Do not use manually typed titles as a substitute for a relationship when the content needs to stay synchronized.

Test deleted, unpublished and unavailable related records.

---

## 12. Dynamic template architecture

Templates should retrieve structured data and render the approved frontend.

Common WordPress templates include:

- `front-page.php`
- `home.php`
- `page.php`
- `single.php`
- `archive.php`
- `single-{post_type}.php`
- `archive-{post_type}.php`
- `taxonomy-{taxonomy}.php`
- `category.php`
- `search.php`
- `404.php`
- `header.php`
- `footer.php`

Use the WordPress template hierarchy rather than duplicating entire page templates unnecessarily.

Extract repeated sections into template parts:

```php
get_template_part('template-parts/sections/hero');
get_template_part('template-parts/sections/services');
get_template_part('template-parts/sections/testimonials');
```

Use a consistent naming convention and predictable folder structure.

Avoid one enormous template file containing every page section and business rule.

---

## 13. Rendering ACF content safely

Retrieve field values using ACF functions and render them with context-appropriate escaping.

Example:

```php
$title = get_field('hero_title');

if (!empty($title)) {
    echo '<h1>' . esc_html($title) . '</h1>';
}
```

For URLs:

```php
$link = get_field('cta_link');

if (!empty($link['url'])) {
    printf(
        '<a href="%s">%s</a>',
        esc_url($link['url']),
        esc_html($link['title'] ?? 'Learn more')
    );
}
```

For images, prefer WordPress attachment functions or the configured ACF image return format. Use responsive image output where possible.

Requirements:

- Escape output for the correct context.
- Validate expected field structure.
- Handle null and empty values.
- Avoid warnings from missing array keys.
- Avoid trusting editor-supplied HTML without an explicit content policy.
- Use `wp_kses_post()` or an appropriate allowlist when limited HTML is intended.
- Do not echo raw values blindly.

---

## 14. Empty states and fallback behavior

Every dynamic section must have a defined empty-state strategy.

Decide whether an empty field should:

- Hide the entire section.
- Hide only the individual item.
- Display an approved fallback.
- Show a neutral empty state in the admin preview.

Do not automatically display placeholder content on the public website.

Avoid:

- Empty headings.
- Empty links.
- Broken image icons.
- Empty card containers.
- Extra separators.
- Unintended blank space.
- Invalid HTML caused by missing fields.

Fallback content must be approved and must not misrepresent the business.

---

## 15. Admin editing experience

The WordPress admin should be understandable to the intended editor.

- Use meaningful field labels.
- Add concise instructions.
- Group related fields.
- Use tabs when they improve navigation.
- Provide clear repeater row labels.
- Use sensible default values.
- Avoid exposing technical implementation fields unnecessarily.
- Restrict access through appropriate capabilities.
- Avoid asking editors to paste raw HTML or CSS.
- Make image replacement and removal straightforward.
- Keep content editing separate from site-wide technical settings.

Test the experience using an account with the actual editor permissions, not only an administrator account.

---

## 16. Prefilling and migrating existing content

When converting an existing HTML website or restructuring content:

1. Inventory all source pages and sections.
2. Identify each content entity.
3. Map source content to WordPress Pages, Posts or CPTs.
4. Map editable values to ACF fields.
5. Map repeated items to Repeaters or appropriate relationships.
6. Map media to the WordPress Media Library.
7. Preserve original text and link destinations.
8. Preserve section order and page structure.
9. Populate all fields with the source content.
10. Verify the frontend against the approved source.

Create a field mapping document.

| Source page/section | Source content | WordPress location | ACF field | Frontend template |
|---|---|---|---|---|
| Home / Hero | Heading | Home page | `hero_title` | Hero section |
| Home / Hero | Image | Media Library | `hero_image` | Hero section |
| Services | Service cards | Service CPT | Service fields | Service archive |
| About / Team | Team entries | Team CPT | Team fields | Team section |

Do not silently rewrite, omit or summarize existing website content during a conversion.

---

## 17. Custom post type URL and permalink design

Plan public URLs before launch.

For each CPT and taxonomy, define:

- Rewrite slug.
- Archive URL.
- Single item URL.
- Taxonomy URL.
- Hierarchy behavior.
- Canonical URL behavior.
- Redirect requirements.

Check for slug collisions with Pages, Posts and other CPTs.

After changing rewrite rules, flush permalinks through the appropriate WordPress admin or deployment procedure. Do not call `flush_rewrite_rules()` on every page request.

Test direct URLs, refreshes, archives, pagination and redirects.

---

## 18. Search, filtering and archives

For CPT archives and taxonomy pages:

- Define which content types appear.
- Define sorting and filtering rules.
- Preserve pagination.
- Validate query parameters.
- Escape output.
- Handle empty results.
- Provide useful no-results feedback.
- Avoid expensive unbounded queries.
- Verify query performance.
- Preserve SEO and canonical behavior.

Use `pre_get_posts` carefully and limit changes to the intended query. Do not unintentionally alter admin queries or unrelated archives.

---

## 19. REST API and headless considerations

Expose CPTs, taxonomies and ACF fields through the REST API only when the project requires it.

Check:

- `show_in_rest` configuration.
- Field exposure and permissions.
- Authentication and authorization.
- Data validation.
- Public versus private fields.
- API response structure.
- Pagination and filtering.
- Cache behavior.
- Error handling.

Do not expose internal fields, private content or sensitive metadata by default.

For headless WordPress with React or Next.js, document the content schema and frontend data dependencies. Test missing fields, draft content and API failures.

---

## 20. Performance and query efficiency

Dynamic content architecture must not create unnecessary database work.

- Avoid repeated identical field lookups in loops where values can be retrieved once.
- Avoid unbounded relationship queries.
- Use pagination for large collections.
- Use appropriate query parameters.
- Avoid loading every post when only a small subset is required.
- Use caching where justified.
- Avoid expensive work on every request.
- Load assets only on relevant templates.
- Review query performance on archive pages.
- Test with realistic content volumes.

Do not optimize based only on assumptions. Measure query count and response time where tools permit.

---

## 21. Security and permissions

- Validate all submitted field values.
- Sanitize values before storage where required.
- Escape values when rendering.
- Check user capabilities for privileged actions.
- Use nonces for custom admin actions and requests.
- Protect REST endpoints.
- Avoid exposing private content.
- Restrict file uploads.
- Do not trust hidden form fields.
- Keep secrets outside source code.
- Do not place credentials in Graphify or Markdown standards.

ACF field visibility in the admin is not a substitute for authorization checks in custom operations.

---

## 22. Testing matrix

Test the content model and its templates.

| Test ID | Scenario | Expected result |
|---|---|---|
| CPT-001 | Create a new CPT entry | Entry saves and appears correctly |
| CPT-002 | Edit an existing entry | Changes persist |
| CPT-003 | Publish/unpublish | Public visibility follows status |
| CPT-004 | Archive page | Correct entries and pagination |
| TAX-001 | Assign taxonomy term | Correct classification |
| TAX-002 | Taxonomy archive | Correct filtered content |
| ACF-001 | Save text field | Frontend updates |
| ACF-002 | Replace image | New image appears |
| ACF-003 | Clear optional field | No broken output |
| ACF-004 | Repeater with zero rows | No broken section |
| ACF-005 | Repeater with many rows | Correct rendering and order |
| ACF-006 | Reorder repeater items | Frontend order updates |
| ACF-007 | Relationship target deleted | Graceful missing-reference handling |
| TMP-001 | Direct template URL | Correct template renders |
| TMP-002 | Missing content | Approved empty state |
| TMP-003 | Mobile layout | Responsive rendering works |
| API-001 | REST access | Only intended data is exposed |

Use `PASS`, `FAIL`, `BLOCKED` or `N/A`. Attach evidence for failures.

---

## 23. Claude Code implementation instructions

When asked to design or modify WordPress content architecture:

1. Read the project's `CLAUDE.md` and applicable WordPress and HTML-to-WordPress standards.
2. Query Graphify for existing CPTs, taxonomies, ACF groups, templates and data dependencies.
3. Inspect the current database and code before creating new structures.
4. Identify whether the content belongs in a Page, Post, CPT, taxonomy or field group.
5. Create a content model and field mapping before implementation.
6. Keep CPT registration in a suitable functionality layer.
7. Use ACF Pro when it is a project requirement; do not silently substitute another editor.
8. Preserve existing field keys and data unless a migration is approved.
9. Build reusable, template-hierarchy-aware rendering.
10. Escape output and handle empty values.
11. Preserve approved design, text, section order and URLs unless changes are explicitly requested.
12. Test admin editing and frontend rendering.
13. Test empty, one-item and many-item states.
14. Test relationships, archives, pagination and direct URLs.
15. Report field groups, CPTs, taxonomies, templates and files changed.
16. Update Graphify with the verified content model and dependencies.

Do not delete fields, rename keys, change public slugs or migrate stored data without a clear plan and approval.

---

## 24. Content architecture documentation template

For every significant content model, record:

### Content type

- Name:
- Post type key:
- Purpose:
- Public:
- Archive:
- Rewrite slug:
- Supported features:
- Capabilities:
- REST exposure:

### Taxonomies

- Taxonomy name:
- Key:
- Hierarchical:
- Public:
- Rewrite slug:
- Associated content types:

### ACF field groups

| Group | Location rule | Field name | Type | Required | Frontend usage |
|---|---|---|---|---|---|
| Hero | Home page | `hero_title` | Text | Yes | Hero heading |
| Hero | Home page | `hero_image` | Image | No | Hero media |

### Templates

- Archive template:
- Single template:
- Page template:
- Template parts:
- Empty-state behavior:
- Related content behavior:

### Dependencies

- Theme:
- Custom plugin:
- ACF Pro:
- Other plugins:
- REST/API dependencies:

---

## 25. Definition of done

A WordPress content architecture is complete only when:

- The content model is documented.
- CPTs and taxonomies have clear purposes.
- ACF field groups are structured and understandable.
- Existing content is preserved or migrated as approved.
- Dynamic templates render the intended design.
- Empty and populated states work.
- Admin editing is usable with the correct permissions.
- Relationships and archive behavior are verified.
- URLs and REST exposure are correct.
- Security and performance are reviewed.
- Tests and evidence are recorded.
- Graphify reflects the verified architecture.

**Core principle:** Build the WordPress admin around the content editors need to manage, and build templates around the approved design that visitors need to see. Keep the content model structured, editable, secure and maintainable.
