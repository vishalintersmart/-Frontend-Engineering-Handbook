
# WordPress Project – Universal QA Checklist

**Document Type:** Reusable QA Checklist  
**Applicable To:** All WordPress websites and custom WordPress themes  
**Purpose:** Prevent recurring defects across future WordPress projects.

---

## How to Use This Checklist

- Mark each item as `PASS`, `FAIL`, `N/A`, or `BLOCKED`.
- Test both the frontend and the WordPress admin panel.
- Test with valid, invalid, empty, boundary, and missing data.
- Retest all failed items after fixes.
- Do not mark an item as passed only because the page looks correct with default content.
- Verify that content added, edited, cleared, or deleted in the backend behaves correctly on the frontend.

### Status Legend

- [ ] PASS
- [ ] FAIL
- [ ] N/A
- [ ] BLOCKED

---

# 1. Project Setup and Environment

- [ ] Correct WordPress version is installed.
- [ ] Correct theme is activated.
- [ ] Required plugins are installed and activated.
- [ ] Unused themes and plugins are removed or disabled.
- [ ] Website works in the intended staging environment.
- [ ] Production and staging URLs are configured correctly.
- [ ] HTTPS is enabled and works without certificate warnings.
- [ ] Site URL and WordPress URL are correct.
- [ ] Permalink structure is configured correctly.
- [ ] Search engine visibility setting is reviewed before launch.
- [ ] Debug mode is disabled in production.
- [ ] No PHP warnings, notices, or fatal errors are visible to users.
- [ ] No unnecessary test content remains.
- [ ] No sample posts, pages, users, menus, or media remain.
- [ ] Admin account security is reviewed.
- [ ] Backup and restore process is available.

---

# 2. Browser Tab, Branding, and Basic Website Identity

- [ ] Website title is correct.
- [ ] Favicon is displayed in the browser tab.
- [ ] Favicon appears correctly on desktop and mobile browsers where supported.
- [ ] Apple touch icon is configured where required.
- [ ] Logo is displayed correctly.
- [ ] Logo links to the correct homepage.
- [ ] Logo is not broken or pixelated.
- [ ] Brand colors are consistent across the website.
- [ ] Correct fonts are loaded.
- [ ] No unwanted placeholder text is visible.
- [ ] No Lorem Ipsum or demo content is visible.
- [ ] Browser tab title is correct for every important page.
- [ ] Social sharing image and metadata are configured where required.

---

# 3. Header, Navigation, Menus, and Footer

## Header

- [ ] Header displays correctly on desktop.
- [ ] Header displays correctly on tablet.
- [ ] Header displays correctly on mobile.
- [ ] Logo alignment is correct.
- [ ] Main menu items are correct.
- [ ] Dropdown menus open and close correctly.
- [ ] Nested submenus work correctly.
- [ ] Current page menu item is highlighted.
- [ ] Current submenu item is highlighted.
- [ ] Hover states work correctly on desktop.
- [ ] Focus states work correctly using keyboard navigation.
- [ ] Menu text is readable in light theme.
- [ ] Menu text is readable in dark theme.
- [ ] Header does not overlap page content.
- [ ] Sticky header behaves correctly while scrolling.
- [ ] Mobile menu opens correctly.
- [ ] Mobile menu closes correctly.
- [ ] Clicking outside the mobile menu behaves correctly.
- [ ] Escape key closes the mobile menu where applicable.
- [ ] Body scrolling is handled correctly when the mobile menu is open.
- [ ] No duplicate menu items are displayed.
- [ ] No unwanted menu items are displayed.
- [ ] No menu item leads to a 404 page.
- [ ] External links open according to the intended behavior.

## Footer

- [ ] Footer layout is correct on desktop.
- [ ] Footer layout is correct on mobile.
- [ ] Footer logo is displayed correctly.
- [ ] Footer links work correctly.
- [ ] Social media links work correctly.
- [ ] Email links open the correct email application.
- [ ] Telephone links work correctly on mobile.
- [ ] Quick links point to valid destinations.
- [ ] No unwanted menu items are displayed.
- [ ] Mobile footer accordions open correctly.
- [ ] Mobile footer accordions close correctly.
- [ ] Accordion behavior matches the requirement.
- [ ] Accordion content does not overlap.
- [ ] Copyright text is correct.
- [ ] Footer does not create horizontal scrolling.

---

# 4. Page and URL Navigation

- [ ] Homepage loads correctly.
- [ ] All published pages load correctly.
- [ ] All internal links work.
- [ ] All external links work.
- [ ] Buttons lead to the intended destination.
- [ ] Anchor links scroll to the correct section.
- [ ] Anchor links work from other pages.
- [ ] Anchor links do not stop at the wrong section.
- [ ] Breadcrumb links work correctly.
- [ ] Back buttons work correctly.
- [ ] CTA buttons work correctly.
- [ ] Navigation arrows move to the correct item.
- [ ] Navigation arrows do not skip items.
- [ ] Carousel next and previous controls work correctly.
- [ ] Carousel counters display the correct values.
- [ ] Pagination works correctly where applicable.
- [ ] Previous and next post links work where applicable.
- [ ] No links redirect to an unexpected page.
- [ ] No links redirect to the homepage unintentionally.
- [ ] No links redirect to a 404 page.
- [ ] No broken links are present.
- [ ] URL slugs are correct.
- [ ] URL casing and trailing slash behavior are consistent.
- [ ] Redirects work correctly after slug changes.
- [ ] 301 redirects are configured where required.

---

# 5. Scroll, Sticky Elements, and Interactive Controls

- [ ] Scroll-to-top button appears according to the requirement.
- [ ] Scroll-to-top button works on the homepage.
- [ ] Scroll-to-top button works on inner pages.
- [ ] Scroll-to-top button works on mobile.
- [ ] Scroll-to-top button is positioned correctly.
- [ ] Scroll-to-top button does not overlap important content.
- [ ] Scroll-down arrow works correctly.
- [ ] Scroll-down arrow moves to the intended section.
- [ ] Scroll-down arrow hides or changes state after use when required.
- [ ] Sticky elements do not cover headings or content.
- [ ] Scroll animations trigger at the correct position.
- [ ] Scroll animations do not cause layout jumps.
- [ ] Interactive controls work without hover.
- [ ] Interactive controls have visible focus states.
- [ ] Disabled controls appear and behave correctly.
- [ ] Loading states are displayed where required.
- [ ] Buttons do not trigger duplicate actions.
- [ ] No console errors occur during interactions.

---

# 6. Responsive Design and Device Compatibility

Test at minimum:

- [ ] Desktop wide screen.
- [ ] Desktop standard screen.
- [ ] Laptop screen.
- [ ] Tablet portrait.
- [ ] Tablet landscape.
- [ ] Mobile portrait.
- [ ] Mobile landscape.
- [ ] iOS Safari.
- [ ] Android Chrome.
- [ ] Desktop Chrome.
- [ ] Desktop Edge.
- [ ] Desktop Firefox.
- [ ] Safari where applicable.

## Responsive Layout

- [ ] No horizontal scrolling is present.
- [ ] No content is cut off.
- [ ] No elements overlap.
- [ ] No text is clipped.
- [ ] No buttons extend outside containers.
- [ ] Images scale correctly.
- [ ] Videos scale correctly.
- [ ] Background images display correctly.
- [ ] Cards resize correctly.
- [ ] Grid layouts adapt correctly.
- [ ] Flex layouts wrap correctly.
- [ ] Containers maintain appropriate spacing.
- [ ] Headings remain readable.
- [ ] Paragraphs remain readable.
- [ ] Forms fit within the viewport.
- [ ] Dropdowns fit within the viewport.
- [ ] Modals fit within the viewport.
- [ ] Tables are usable on mobile.
- [ ] Carousels are usable on touch devices.
- [ ] Touch targets are sufficiently large.
- [ ] Hover-only functionality is not required on mobile.
- [ ] Sticky elements do not cover content.
- [ ] Browser safe areas are considered where required.
- [ ] iOS viewport and fixed-position behavior are tested.
- [ ] Orientation changes do not break the layout.

---

# 7. Light Theme and Dark Theme

- [ ] Light theme displays correctly.
- [ ] Dark theme displays correctly.
- [ ] Text is readable in both themes.
- [ ] Headings are readable in both themes.
- [ ] Paragraphs are readable in both themes.
- [ ] Buttons are readable in both themes.
- [ ] Navigation menus are readable in both themes.
- [ ] Dropdown options are readable in both themes.
- [ ] Form placeholders are readable in both themes.
- [ ] Form input text is readable in both themes.
- [ ] Borders are visible in both themes.
- [ ] Icons are visible in both themes.
- [ ] Navigation arrows are visible in both themes.
- [ ] Background images maintain sufficient contrast.
- [ ] Watermarks do not become invisible or excessively visible.
- [ ] Focus states are visible in both themes.
- [ ] Theme switching does not cause layout shifts.
- [ ] Theme preference is retained if required.
- [ ] No hardcoded color causes text to disappear.
- [ ] No white text appears on a white background.
- [ ] No dark text appears on a dark background.

---

# 8. Forms and Validation

Test every form on the website, including contact forms, enquiry forms, newsletter forms, FAQ forms, booking forms, and custom forms.

## Form UI

- [ ] Correct form fields are displayed.
- [ ] Field labels are correct.
- [ ] Placeholder text is correct.
- [ ] Placeholder color is consistent.
- [ ] Required fields are clearly identified.
- [ ] Optional fields are clearly identified.
- [ ] Input fields have consistent styling.
- [ ] Dropdown fields work correctly.
- [ ] Textareas resize or behave correctly.
- [ ] Radio buttons work correctly.
- [ ] Checkboxes work correctly.
- [ ] File upload fields work correctly where applicable.
- [ ] Date fields work correctly where applicable.
- [ ] Form layout is responsive.
- [ ] Form controls are accessible by keyboard.
- [ ] Focus states are visible.
- [ ] Error messages are displayed near the relevant field.

## Validation

- [ ] Submit empty form.
- [ ] Submit form with only spaces.
- [ ] Submit form with missing required fields.
- [ ] Submit form with invalid email.
- [ ] Submit form with valid email.
- [ ] Submit form with invalid phone number.
- [ ] Submit form with valid phone number.
- [ ] Submit form with too-short values.
- [ ] Submit form with too-long values.
- [ ] Submit form with special characters.
- [ ] Submit form with numbers in text-only fields.
- [ ] Submit form with letters in numeric fields.
- [ ] Submit form with invalid dropdown selection.
- [ ] Submit form with invalid file type.
- [ ] Submit form with oversized file.
- [ ] Submit form with malicious-looking input.
- [ ] Verify client-side validation.
- [ ] Verify server-side validation.
- [ ] Verify required field messages.
- [ ] Verify error message spelling and grammar.
- [ ] Verify errors disappear after correction.
- [ ] Verify valid data can be submitted.
- [ ] Verify duplicate submissions are prevented where required.
- [ ] Verify form does not redirect unexpectedly.
- [ ] Verify form does not redirect to a 404 page.
- [ ] Verify success message is displayed.
- [ ] Verify failure message is displayed.
- [ ] Verify form resets only when intended.
- [ ] Verify entered data is not lost unexpectedly.

## Form Submission and Notifications

- [ ] Form submission reaches the configured recipient.
- [ ] Admin email notification is received.
- [ ] User confirmation email is received where required.
- [ ] Email subject is correct.
- [ ] Email sender is configured correctly.
- [ ] Reply-to address is correct.
- [ ] Submitted field values appear correctly in the email.
- [ ] Form entries are saved in the configured system.
- [ ] Admin can access form entries.
- [ ] Admin can manage email notifications.
- [ ] SMTP configuration is tested.
- [ ] Spam protection is enabled where required.
- [ ] reCAPTCHA works where required.
- [ ] Honeypot protection works where required.
- [ ] Form data is not exposed in the URL.
- [ ] Sensitive form data is handled securely.

---

# 9. WordPress Admin Panel and CMS

- [ ] Admin login works correctly.
- [ ] Authorized users can access required admin sections.
- [ ] Unauthorized users cannot access restricted sections.
- [ ] Admin menu contains only required options.
- [ ] Unwanted post types are removed or hidden.
- [ ] Unwanted pages are removed or hidden.
- [ ] Unwanted taxonomies are removed or hidden.
- [ ] Unwanted dashboard widgets are removed where required.
- [ ] Admin labels are clear and consistent.
- [ ] Field groups are organized logically.
- [ ] Field labels are correct.
- [ ] Field descriptions are clear.
- [ ] Required fields are marked correctly.
- [ ] Optional fields are marked correctly.
- [ ] Field types match the intended content.
- [ ] Repeater fields work correctly.
- [ ] Add, edit, reorder, and delete actions work correctly.
- [ ] Media upload works correctly.
- [ ] Media replacement works correctly.
- [ ] Media deletion behaves correctly.
- [ ] Admin forms save without errors.
- [ ] Admin forms display saved values after refresh.
- [ ] Admin fields are not unnecessarily duplicated.
- [ ] Admin fields are not displayed when they are not used.
- [ ] Every frontend-managed element has a corresponding backend field where required.
- [ ] Every backend field is used correctly on the frontend.
- [ ] Field ordering matches the frontend content flow.
- [ ] No irrelevant demo content is pre-filled.
- [ ] Default values are intentional and documented.
- [ ] Empty fields behave according to the approved requirement.
- [ ] Admin changes do not affect unrelated sections.

---

# 10. Backend-to-Frontend Content Mapping

For every editable field:

- [ ] Create content in the backend.
- [ ] Save the content.
- [ ] Refresh the admin page.
- [ ] Verify the saved content remains.
- [ ] Open the frontend.
- [ ] Verify the exact content is displayed.
- [ ] Edit the content.
- [ ] Verify the updated content appears on the frontend.
- [ ] Clear the field.
- [ ] Verify the empty-state behavior.
- [ ] Delete the content where applicable.
- [ ] Verify the frontend behavior after deletion.
- [ ] Test special characters.
- [ ] Test long content.
- [ ] Test short content.
- [ ] Test line breaks.
- [ ] Test HTML or formatted content where allowed.
- [ ] Test multiple records.
- [ ] Test record ordering.
- [ ] Test record deletion.
- [ ] Test record duplication.
- [ ] Test content after cache clearing.

## Field Mapping Checks

- [ ] Correct backend field is connected to the correct frontend element.
- [ ] No field displays another field's value.
- [ ] No stale content is displayed.
- [ ] No unrelated default content appears.
- [ ] No hardcoded text replaces editable content.
- [ ] No hardcoded image replaces an uploaded image.
- [ ] No hardcoded button URL replaces the configured URL.
- [ ] No hardcoded button label replaces the configured label.
- [ ] No missing field causes a PHP or JavaScript error.
- [ ] Field names are unique and meaningful.
- [ ] Field data types are handled correctly.
- [ ] Boolean fields behave correctly.
- [ ] Repeater data is rendered correctly.
- [ ] Relationship fields return the correct content.
- [ ] Content is displayed in the correct order.

---

# 11. Empty States, Default Values, and Missing Data

Test every editable section without entering optional content.

- [ ] Empty text field does not display unwanted default text.
- [ ] Cleared heading remains empty when required.
- [ ] Cleared subtitle remains empty when required.
- [ ] Cleared paragraph remains empty when required.
- [ ] Cleared button label behaves correctly.
- [ ] Cleared button URL behaves correctly.
- [ ] Cleared watermark behaves correctly.
- [ ] Cleared image behaves correctly.
- [ ] Cleared icon behaves correctly.
- [ ] Missing image does not create a broken image.
- [ ] Missing image displays an approved fallback image where required.
- [ ] Missing image hides the image area where required.
- [ ] Missing icon does not display an incorrect default icon.
- [ ] Missing optional section does not break the layout.
- [ ] Missing repeater item does not break the layout.
- [ ] Empty list does not display empty bullets.
- [ ] Empty carousel does not break navigation.
- [ ] Empty button does not display an unusable button.
- [ ] Empty iframe does not display broken content.
- [ ] Empty map field behaves correctly.
- [ ] Empty link field does not create an invalid link.
- [ ] Empty content does not create excessive blank space.
- [ ] Empty content does not cause PHP warnings.
- [ ] Empty content does not cause JavaScript errors.
- [ ] Default values are displayed only when approved.
- [ ] Default values are consistent across all pages.
- [ ] Fallback behavior is documented.

---

# 12. Images, Icons, Galleries, and Media

- [ ] All images load correctly.
- [ ] No broken image icons are displayed.
- [ ] Uploaded images appear on the frontend.
- [ ] Correct image is displayed after replacement.
- [ ] Image dimensions are appropriate.
- [ ] Images are not stretched incorrectly.
- [ ] Images are not cropped unexpectedly.
- [ ] Image object-fit behavior is correct.
- [ ] Background images display correctly.
- [ ] Background image positioning is correct.
- [ ] Background image overlay is correct.
- [ ] Gallery images display correctly.
- [ ] Multiple gallery images do not break the layout.
- [ ] Gallery navigation works correctly.
- [ ] Gallery counters are correct.
- [ ] Lightbox opens correctly where applicable.
- [ ] Lightbox closes correctly.
- [ ] Images have appropriate alt text.
- [ ] Decorative images use appropriate empty alt text where applicable.
- [ ] Image filenames are meaningful where required.
- [ ] Images are compressed and optimized.
- [ ] WebP or other supported formats are used where appropriate.
- [ ] Lazy loading is applied where appropriate.
- [ ] Above-the-fold images are prioritized appropriately.
- [ ] Icons display correctly.
- [ ] Uploaded icons replace default icons correctly.
- [ ] Missing icons behave according to the requirement.
- [ ] SVG files are handled securely.
- [ ] No unwanted image is displayed in place of the uploaded image.

---

# 13. Sections, Cards, Grids, and Dynamic Components

- [ ] Every section has the correct heading.
- [ ] Every section has the correct content.
- [ ] Section order matches the approved design.
- [ ] Section spacing is consistent.
- [ ] Section padding is consistent.
- [ ] Cards have consistent height where required.
- [ ] Cards align correctly.
- [ ] Cards wrap correctly on smaller screens.
- [ ] Cards do not overflow their containers.
- [ ] Card images have consistent behavior.
- [ ] Card buttons work correctly.
- [ ] Card hover states work correctly.
- [ ] Card counts are accurate.
- [ ] Card counters do not skip numbers.
- [ ] Adding one item updates the count correctly.
- [ ] Removing one item updates the count correctly.
- [ ] Adding many items does not break the layout.
- [ ] Reordering items works correctly.
- [ ] Empty item lists behave correctly.
- [ ] Long titles do not break the layout.
- [ ] Long descriptions do not break the layout.
- [ ] Short content does not create inconsistent alignment.
- [ ] Dynamic sections support the approved number of items.
- [ ] Components remain usable beyond the normal sample data.
- [ ] Components do not depend on hardcoded item counts.
- [ ] Components do not depend on fixed text length.
- [ ] Components do not depend on a specific image size.

---

# 14. Typography, Spacing, and Visual Quality

- [ ] Font family is correct.
- [ ] Font weights are correct.
- [ ] Font sizes are correct.
- [ ] Heading hierarchy is consistent.
- [ ] Line heights are correct.
- [ ] Letter spacing is correct.
- [ ] Text alignment is correct.
- [ ] Text does not overflow containers.
- [ ] Text does not overlap other elements.
- [ ] Text remains readable on mobile.
- [ ] Text remains readable in both themes.
- [ ] Section padding is consistent.
- [ ] Card padding is consistent.
- [ ] Spacing between containers is consistent.
- [ ] Spacing between headings and paragraphs is correct.
- [ ] Spacing between buttons is correct.
- [ ] Watermarks have correct size and positioning.
- [ ] Watermarks do not overlap important content.
- [ ] Watermarks do not appear fully when they should be clipped or masked.
- [ ] Borders and corner radii are consistent.
- [ ] Shadows are consistent.
- [ ] Hover transitions are consistent.
- [ ] Animations are smooth.
- [ ] Reduced-motion behavior is considered.
- [ ] No unexpected layout shift occurs while fonts load.
- [ ] No visual defect is visible at common screen sizes.

---

# 15. 404 Page and Error Handling

- [ ] 404 page loads correctly.
- [ ] 404 page has the correct title.
- [ ] 404 page has the correct message.
- [ ] 404 page has a working homepage button.
- [ ] 404 page buttons lead to the correct destination.
- [ ] 404 page is responsive.
- [ ] 404 page works in light theme.
- [ ] 404 page works in dark theme.
- [ ] 404 page content can be managed from the backend where required.
- [ ] Invalid URLs show the correct 404 page.
- [ ] Broken internal links do not expose server errors.
- [ ] PHP errors are not shown to visitors.
- [ ] JavaScript errors do not break the whole page.
- [ ] Form failures show a user-friendly message.
- [ ] Server errors are logged appropriately.
- [ ] Error pages do not contain placeholder content.

---

# 16. SEO Checklist

## Basic SEO

- [ ] Every important page has a unique title tag.
- [ ] Every important page has a meta description.
- [ ] Meta descriptions are relevant and not duplicated unnecessarily.
- [ ] One appropriate H1 exists per page where applicable.
- [ ] Heading hierarchy is logical.
- [ ] Important content is crawlable.
- [ ] URLs are readable and meaningful.
- [ ] Canonical URLs are configured correctly.
- [ ] No unintended noindex tag is present.
- [ ] No unintended nofollow directive is present.
- [ ] Open Graph title is correct.
- [ ] Open Graph description is correct.
- [ ] Open Graph image is correct.
- [ ] Twitter/X card metadata is configured where required.
- [ ] Sitemap is generated correctly.
- [ ] Sitemap contains intended URLs only.
- [ ] Robots.txt is configured according to the launch requirement.
- [ ] Robots.txt does not block important pages or assets.
- [ ] Staging environment is not accidentally indexable.
- [ ] Production environment is indexable only when approved.
- [ ] Redirects are correct.
- [ ] No duplicate content is created unintentionally.
- [ ] Structured data is valid where implemented.
- [ ] Breadcrumb structured data is valid where implemented.
- [ ] Organization or business structured data is correct where applicable.
- [ ] Local business data is correct where applicable.

## Image SEO

- [ ] Images have descriptive alt text.
- [ ] Decorative images have appropriate alt handling.
- [ ] Image dimensions are defined where appropriate.
- [ ] Images are optimized.
- [ ] Image filenames are meaningful where required.
- [ ] Image links do not lead to broken media pages.

---

# 17. HTML, CSS, and JavaScript Validation

- [ ] HTML validation is completed.
- [ ] No duplicate IDs exist.
- [ ] HTML elements are properly nested.
- [ ] HTML tags are properly closed.
- [ ] Form labels are correctly associated with inputs.
- [ ] Buttons use appropriate button elements.
- [ ] Links use appropriate anchor elements.
- [ ] Images have valid alt attributes.
- [ ] No invalid HTML attributes are present.
- [ ] No invalid ARIA attributes are present.
- [ ] CSS has no critical errors.
- [ ] CSS does not cause horizontal overflow.
- [ ] JavaScript has no console errors.
- [ ] JavaScript has no uncaught exceptions.
- [ ] JavaScript events are not registered repeatedly.
- [ ] Third-party scripts load correctly.
- [ ] Scripts do not block important content unnecessarily.
- [ ] No unused test scripts remain.
- [ ] No debug output is visible.
- [ ] No broken asset URLs exist.
- [ ] No mixed-content warnings exist.
- [ ] No missing font or image requests exist.

---

# 18. Performance and Page Speed

Test representative pages, not only the homepage.

- [ ] Homepage performance is tested.
- [ ] At least one inner page is tested.
- [ ] A page with forms is tested.
- [ ] A page with galleries or large images is tested.
- [ ] A page with dynamic sections is tested.
- [ ] Mobile performance is tested.
- [ ] Desktop performance is tested.
- [ ] Page load time is reviewed.
- [ ] Largest Contentful Paint is reviewed.
- [ ] Cumulative Layout Shift is reviewed.
- [ ] Interaction to Next Paint is reviewed where available.
- [ ] Render-blocking resources are reviewed.
- [ ] Unused CSS is reviewed.
- [ ] Unused JavaScript is reviewed.
- [ ] Images are compressed.
- [ ] Images are served in suitable dimensions.
- [ ] Lazy loading is configured correctly.
- [ ] Critical images are prioritized.
- [ ] Fonts are optimized.
- [ ] Excessive animation is reviewed.
- [ ] Third-party scripts are reviewed.
- [ ] Plugin impact is reviewed.
- [ ] Caching is configured.
- [ ] Browser caching is configured where applicable.
- [ ] Server response time is reviewed.
- [ ] Database queries are reviewed where applicable.
- [ ] No unnecessary API calls are made.
- [ ] No repeated requests are made unnecessarily.
- [ ] Performance is retested after optimization.
- [ ] Performance is tested on a real mobile device where possible.

---

# 19. Security Checklist

- [ ] HTTPS is enabled.
- [ ] SSL certificate is valid.
- [ ] WordPress core is updated.
- [ ] Themes are updated.
- [ ] Plugins are updated.
- [ ] Unused plugins are removed.
- [ ] Unused themes are removed.
- [ ] Strong admin passwords are used.
- [ ] Unnecessary admin users are removed.
- [ ] User roles and permissions are reviewed.
- [ ] Login protection is enabled where required.
- [ ] Brute-force protection is enabled where required.
- [ ] reCAPTCHA is enabled on public forms where required.
- [ ] Honeypot or equivalent spam protection is enabled where required.
- [ ] Server security headers are reviewed.
- [ ] Content-Security-Policy is reviewed where applicable.
- [ ] X-Content-Type-Options is reviewed.
- [ ] Referrer-Policy is reviewed.
- [ ] Permissions-Policy is reviewed.
- [ ] HSTS is reviewed where appropriate.
- [ ] Clickjacking protection is reviewed.
- [ ] Directory listing is disabled.
- [ ] Sensitive files are not publicly accessible.
- [ ] Debug logs are not publicly accessible.
- [ ] Backup files are not publicly accessible.
- [ ] Environment files are not publicly accessible.
- [ ] Git files and folders are not publicly accessible.
- [ ] Development folders are not publicly accessible.
- [ ] Admin endpoints are protected as required.
- [ ] File upload restrictions are configured.
- [ ] Uploaded files are validated.
- [ ] User input is sanitized.
- [ ] Output is escaped appropriately.
- [ ] Nonces are used for protected actions where required.
- [ ] SQL queries use safe parameterization.
- [ ] Email headers cannot be injected.
- [ ] Security scan is completed.
- [ ] No critical security issue remains open.

---

# 20. Accessibility Checklist

- [ ] Keyboard navigation works.
- [ ] Focus indicators are visible.
- [ ] Logical tab order is maintained.
- [ ] Images have appropriate alternative text.
- [ ] Form inputs have labels.
- [ ] Error messages are accessible.
- [ ] Buttons have meaningful names.
- [ ] Links have meaningful text.
- [ ] Color is not the only way to communicate information.
- [ ] Text contrast is sufficient.
- [ ] Interactive controls are usable on mobile.
- [ ] Dropdowns are keyboard accessible.
- [ ] Modals can be closed with the keyboard where applicable.
- [ ] Decorative elements are hidden from assistive technology where appropriate.
- [ ] Heading hierarchy is logical.
- [ ] Tables have appropriate headers where applicable.
- [ ] Videos have captions where required.
- [ ] Motion does not create accessibility problems.
- [ ] Reduced-motion preference is respected where applicable.

---

# 21. Content and Editorial Review

- [ ] All page content is approved.
- [ ] Spelling is checked.
- [ ] Grammar is checked.
- [ ] Capitalization is consistent.
- [ ] Phone numbers are correct.
- [ ] Email addresses are correct.
- [ ] External URLs are correct.
- [ ] Legal links are correct where required.
- [ ] Privacy policy content is correct where required.
- [ ] Terms content is correct where required.
- [ ] Copyright information is correct.
- [ ] No placeholder content remains.
- [ ] No unwanted page or menu exists.
- [ ] No unwanted post type exists.
- [ ] No duplicate content exists.
- [ ] Content is consistent between desktop and mobile.
- [ ] Content is consistent between light and dark themes.
- [ ] Content entered in the backend is reflected correctly on the frontend.

---

# 22. Cross-Browser and Regression Testing

- [ ] Test all major user journeys after every major fix.
- [ ] Retest all previously failed issues.
- [ ] Retest all affected pages after theme changes.
- [ ] Retest all affected pages after plugin updates.
- [ ] Retest forms after SMTP or security changes.
- [ ] Retest navigation after permalink changes.
- [ ] Retest SEO after header or plugin changes.
- [ ] Retest responsive layouts after CSS changes.
- [ ] Retest dynamic sections after backend field changes.
- [ ] Retest empty states after fallback changes.
- [ ] Retest performance after adding scripts or plugins.
- [ ] Retest light and dark themes after color changes.
- [ ] Retest iOS after fixed-position or viewport changes.
- [ ] Retest all important pages after deployment.
- [ ] Verify no new console errors were introduced.
- [ ] Verify no new broken links were introduced.
- [ ] Verify no new missing assets were introduced.

---

# 23. Final Pre-Launch Checklist

- [ ] All critical defects are fixed.
- [ ] All high-priority defects are fixed or formally accepted.
- [ ] No broken links remain.
- [ ] No broken images remain.
- [ ] No unwanted pages remain.
- [ ] No unwanted menu items remain.
- [ ] No unwanted admin options remain.
- [ ] All forms submit successfully.
- [ ] All form validations work.
- [ ] Admin email notifications work.
- [ ] Spam protection works.
- [ ] SEO metadata is reviewed.
- [ ] Robots.txt is reviewed.
- [ ] Sitemap is reviewed.
- [ ] Security headers are reviewed.
- [ ] HTTPS is working.
- [ ] Performance is reviewed on mobile and desktop.
- [ ] Responsive testing is completed.
- [ ] Light and dark theme testing is completed where applicable.
- [ ] iOS testing is completed where applicable.
- [ ] HTML and console errors are reviewed.
- [ ] 404 page is working.
- [ ] Backups are available.
- [ ] Production debug mode is disabled.
- [ ] Cache is cleared and the website is retested.
- [ ] Final client content is verified.
- [ ] Final QA report is prepared.
- [ ] Release approval is received.

---

# 24. QA Sign-Off

| Item | Details |
|---|---|
| Project Name | |
| Environment | |
| Website URL | |
| WordPress Version | |
| Theme | |
| Tested By | |
| Test Start Date | |
| Test End Date | |
| Browser/Device Coverage | |
| Total Test Cases | |
| Passed | |
| Failed | |
| Blocked | |
| Not Applicable | |
| Critical Defects | |
| High-Priority Defects | |
| Medium-Priority Defects | |
| Low-Priority Defects | |
| Retesting Completed | |
| Final Status | |
| QA Sign-Off | |
| Client/Stakeholder Approval | |

---

## Recommended QA Rule

**Never approve a WordPress project only by checking the visible design.**

Every project must be tested in three states:

1. **Normal state:** Content is filled and everything is configured.
2. **Empty state:** Optional fields, images, links, and repeaters are empty.
3. **Stress state:** Long text, multiple items, missing data, invalid input, mobile screens, and repeated interactions.

A WordPress project is ready for release only when the frontend, backend, content mapping, forms, responsive layout, SEO, performance, security, and error handling have all been reviewed.
