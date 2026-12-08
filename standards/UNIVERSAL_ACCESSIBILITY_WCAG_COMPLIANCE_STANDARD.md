# Universal Website Accessibility & WCAG Compliance Standard

**Document type:** Reusable accessibility and inclusive design engineering standard  
**Applies to:** HTML websites, WordPress, React, Next.js and website backends that render user-facing experiences  
**Purpose:** Build websites that people can perceive, understand, navigate and operate across different abilities, devices and assistive technologies.

---

## 1. Accessibility principles

Accessibility is a core quality requirement, not a final visual polish task.

Build interfaces so users can:

- Perceive information and interface controls.
- Operate navigation and interactive features.
- Understand content, labels, instructions and feedback.
- Use the website with assistive technologies.
- Navigate using a keyboard without being trapped.
- Zoom and reflow content without losing essential functionality.

Use the current applicable WCAG standard and the project's legal, contractual and organizational requirements. WCAG 2.2 Level AA is a useful target for many modern website projects, but confirm the required version and conformance level rather than assuming it applies universally.

Do not claim WCAG compliance based only on an automated scan. Accessibility conformance requires manual review and testing with representative assistive technologies.

---

## 2. Accessibility discovery

At project start, identify:

- Required WCAG version and conformance level.
- Applicable laws, procurement requirements or client standards.
- Main user journeys and high-impact pages.
- Forms, menus, dialogs, carousels, accordions and other interactive components.
- Content types: text, images, video, audio, documents and embedded services.
- Supported browsers, devices and assistive technologies.
- Whether third-party widgets are in scope.
- Required accessibility statement or feedback contact.
- Existing accessibility defects and remediation priorities.

Record any known limitations, third-party constraints and agreed exceptions. Do not silently treat inaccessible third-party behavior as compliant.

---

## 3. Semantic HTML

Use native HTML elements according to their meaning.

- Use `<header>`, `<nav>`, `<main>`, `<footer>`, `<section>` and `<article>` appropriately.
- Use headings to create a meaningful content hierarchy.
- Use `<button>` for actions.
- Use `<a>` for navigation.
- Use `<label>` for form controls.
- Use lists for groups of related items.
- Use tables for tabular data, not page layout.
- Use native disclosure elements or correctly implemented accessible components for expandable content.
- Use landmarks to help screen-reader users navigate.
- Avoid using generic `<div>` and `<span>` elements where a native semantic element is suitable.

Do not choose an element solely because its default appearance matches the design. Style the correct semantic element instead.

---

## 4. Page structure and headings

- Provide one clear primary page heading in the content structure.
- Use headings in a logical hierarchy.
- Do not skip heading levels merely to achieve a visual font size.
- Use CSS classes for visual sizing.
- Ensure every page has a descriptive document title.
- Provide a meaningful main content region.
- Use descriptive landmark labels when multiple landmarks of the same type exist.
- Ensure repeated site navigation does not overwhelm the page content.
- Provide a skip link to the main content.

A heading should describe the section that follows. Do not use headings only as decorative text.

---

## 5. Keyboard accessibility

All interactive functionality must be operable using a keyboard.

Test with:

- `Tab` and `Shift + Tab` to move focus.
- `Enter` and `Space` to activate appropriate controls.
- Arrow keys for components that use a documented arrow-key interaction pattern.
- `Escape` to close dismissible dialogs and menus where expected.

Requirements:

- Keep a logical focus order.
- Make keyboard focus visible.
- Do not create keyboard traps.
- Ensure hidden or inactive controls are not incorrectly focusable.
- Ensure custom widgets follow an appropriate keyboard interaction pattern.
- Return focus sensibly after closing dialogs or overlays.
- Do not use positive `tabindex` values to force an artificial focus sequence.
- Do not remove browser focus outlines without providing a clearly visible replacement.

Keyboard users must be able to reach and operate every important action, including menus, forms, accordions, dialogs and media controls.

---

## 6. Focus visibility and management

- Use a clear focus indicator with sufficient contrast.
- Do not rely on subtle color changes alone.
- Ensure sticky headers and floating elements do not obscure focused controls.
- When opening a modal dialog, move focus into it appropriately.
- Keep keyboard focus within a modal while it is modal.
- Restore focus to the invoking control when the modal closes, where appropriate.
- When navigation changes the page or view, provide a sensible focus or announcement strategy.
- Avoid unexpected focus jumps during dynamic updates.

Test focus visibility against every major background and component state.

---

## 7. Color contrast and visual communication

Check text and interface contrast against the applicable WCAG criteria.

For WCAG 2.x AA, common minimum contrast ratios are:

- Normal text: 4.5:1.
- Large text: 3:1.
- Meaningful non-text UI components and graphical objects: 3:1 against adjacent colors, subject to the criterion's scope and exceptions.

Additional rules:

- Do not communicate status through color alone.
- Pair color with text, icons, patterns or other meaningful cues.
- Check hover, focus, active, disabled, error and success states.
- Check text over images and gradients.
- Avoid low-contrast placeholder text.
- Do not assume a brand palette is accessible without testing.
- Test dark and light themes independently if both exist.

Do not reduce text contrast to achieve a fashionable muted appearance.

---

## 8. Typography, zoom and reflow

- Use readable font sizes and line heights.
- Avoid long passages with excessively wide line lengths.
- Do not use images of text where real text can be used.
- Allow text spacing overrides without clipping or overlap.
- Ensure content remains usable at 200% text resizing.
- Test browser zoom to 400% at a viewport equivalent to 320 CSS pixels wide, where applicable to WCAG reflow.
- Avoid fixed heights that cut off enlarged text.
- Allow navigation and controls to adapt at narrow widths.
- Ensure horizontal scrolling is not required for ordinary page content, except where the content type genuinely requires two-dimensional layout.

Check text wrapping in buttons, navigation, cards, dialogs, tables and form errors.

---

## 9. Images and non-text content

Every meaningful image needs an appropriate text alternative.

- Use descriptive `alt` text for informative images.
- Use empty `alt=""` for decorative images that should be ignored by assistive technology.
- Do not repeat nearby text unnecessarily in alt descriptions.
- Describe the purpose or information conveyed, not every visual detail.
- Use accessible names for icon-only controls.
- Provide equivalent text for charts, diagrams and complex visuals.
- Ensure image-based links communicate their destination or action.
- Avoid using background images for essential information unless an equivalent text alternative is available.

Alt text should be concise and contextual. Do not begin every description with “image of” unless that wording adds useful meaning.

---

## 10. Links and buttons

- Link text must describe the destination or purpose.
- Avoid vague text such as “click here” when the destination is not clear from context.
- Use buttons for actions and links for navigation.
- Ensure controls have accessible names.
- Give icon-only buttons a programmatic label.
- Make touch targets sufficiently large and spaced.
- Avoid nested interactive controls.
- Ensure disabled states are conveyed programmatically and visually.
- Indicate external navigation or file downloads when users would benefit from knowing.

Do not create clickable `<div>` elements when a native button or link is suitable.

---

## 11. Forms and validation

Forms must be understandable and operable without relying only on visual layout.

### Labels and instructions

- Provide a persistent visible label for each input.
- Associate labels programmatically with controls.
- Mark required fields in text, not color alone.
- Explain expected formats before submission where useful.
- Group related fields with `<fieldset>` and `<legend>` where appropriate.
- Use suitable input types and autocomplete tokens.
- Do not use placeholder text as the only label.

### Validation and errors

- Identify errors in text.
- Associate error messages with the relevant controls.
- Set appropriate invalid state information.
- Explain how to correct the error.
- Preserve valid entered values after recoverable errors.
- Provide an error summary for longer or complex forms.
- Move focus to or announce the error summary when appropriate.
- Announce dynamically inserted feedback to assistive technologies.
- Do not clear the entire form after a validation failure.

### Testing

Test empty, whitespace-only, invalid, boundary-length, Unicode and malformed values. Confirm that server-side validation is also present; browser validation alone is not a security control.

---

## 12. Navigation, menus and mega menus

- Use semantic navigation landmarks.
- Provide a clear accessible name for each navigation region where needed.
- Ensure menus work with keyboard and pointer.
- Do not make hover the only way to open a submenu.
- Ensure touch users can open and close submenus.
- Expose expanded/collapsed state programmatically.
- Keep focus order logical.
- Support Escape to close dismissible menus where expected.
- Avoid focus loss when menus open or close.
- Ensure the current page is identified where appropriate.
- Make mobile navigation usable without trapping focus.

A visually animated menu must remain understandable and operable when animation is disabled.

---

## 13. Accordions, tabs, carousels and dialogs

### Accordions

- Use a button for each disclosure trigger.
- Expose expanded/collapsed state.
- Associate the trigger with its panel.
- Support keyboard activation.
- Ensure expanded content is available to assistive technology.

### Tabs

- Use an appropriate tablist, tab and tabpanel relationship.
- Expose selected state.
- Implement the expected keyboard navigation pattern.
- Keep focus and selection behavior consistent.
- Ensure inactive panels are not incorrectly exposed as active content.

### Carousels

- Provide accessible previous/next controls.
- Make the current slide understandable.
- Do not auto-rotate without an appropriate pause/stop mechanism.
- Pause movement when keyboard focus or pointer interaction requires it.
- Avoid announcing every automatic slide change unnecessarily.
- Ensure off-screen slides do not create confusing focus stops.

### Dialogs and modals

- Give the dialog an accessible name.
- Move focus into the dialog when opened.
- Keep focus within a modal dialog while it is active.
- Support Escape when dismissal is allowed.
- Provide a visible close control.
- Restore focus appropriately on close.
- Prevent background content from being interacted with while truly modal.

Use established accessible component patterns rather than improvising custom ARIA behavior.

---

## 14. Video, audio and animation

- Provide captions for prerecorded video with meaningful speech or relevant audio.
- Provide transcripts for audio-only content where appropriate.
- Provide audio description or an equivalent alternative when essential visual information is not otherwise available.
- Provide controls for media playback.
- Do not autoplay audio.
- Avoid flashing content that can trigger seizures.
- Respect `prefers-reduced-motion`.
- Provide a way to pause, stop or hide qualifying moving or auto-updating content.
- Avoid essential information being available only during animation.
- Ensure animated transitions do not prevent keyboard or screen-reader use.

For GSAP, ScrollTrigger, Lenis and other motion libraries:

- Provide a reduced-motion experience.
- Avoid scroll hijacking.
- Keep focus behavior stable.
- Do not hide important content permanently if animation initialization fails.
- Ensure content remains available without JavaScript-driven motion.
- Test touch, keyboard and screen-reader behavior.

---

## 15. Accessible responsive design

Test accessibility at the same responsive breakpoints used for visual QA.

- Do not hide essential content on mobile.
- Ensure mobile menus and dialogs are keyboard accessible.
- Avoid clipped text and overlapping controls.
- Maintain readable spacing and touch target size.
- Ensure landscape and portrait layouts work.
- Avoid horizontal overflow for ordinary content.
- Ensure zoom and text enlargement remain usable.
- Check sticky and fixed elements for content obstruction.
- Test on real mobile browsers where possible.

Responsive design is not complete if the layout adapts visually but controls become inaccessible.

---

## 16. WordPress accessibility

- Use accessible themes and components as a baseline, then test the actual implementation.
- Use semantic template markup.
- Preserve heading hierarchy in editable content.
- Provide accessible labels and error messages in forms.
- Check navigation menus, accordions, sliders and popups.
- Ensure editors can enter meaningful alternative text.
- Avoid inaccessible page-builder widgets where possible.
- Test plugin-generated frontend output.
- Keep focus indicators visible after theme styling.
- Ensure custom blocks and shortcodes produce valid semantic markup.
- Do not assume a plugin's accessibility claim guarantees the complete website is accessible.

Test both the public frontend and relevant editor workflows where they affect content accessibility.

---

## 17. React and Next.js accessibility

- Use semantic HTML in components.
- Preserve labels and accessible names through reusable component APIs.
- Avoid unnecessary custom ARIA.
- Manage focus after route changes and dialog interactions where appropriate.
- Announce asynchronous status and errors when users need to know.
- Ensure hydration does not create inaccessible duplicate or missing controls.
- Keep server-rendered content meaningful.
- Ensure client-side validation is paired with server-side validation.
- Test loading, empty, error and success states.
- Ensure custom component libraries preserve keyboard and screen-reader behavior.

A component is not accessible merely because its visual appearance matches a design system.

---

## 18. ARIA usage

Use native HTML semantics first. Add ARIA only when native semantics do not sufficiently communicate the role, name, state or relationship.

Rules:

- Do not override a correct native role unnecessarily.
- Ensure every interactive control has an accessible name.
- Keep ARIA state synchronized with the actual UI state.
- Reference valid element IDs.
- Do not use ARIA to make a non-interactive element appear interactive without implementing the required behavior.
- Do not add redundant labels that create confusing announcements.
- Test custom widgets with real assistive technology.

Remember: ARIA can improve semantics, but it cannot create keyboard behavior, focus management or functional interaction by itself.

---

## 19. Accessibility testing strategy

Combine automated checks with manual testing.

### Automated checks

Use appropriate tools such as:

- axe DevTools or axe-core
- Lighthouse accessibility audits
- WAVE
- Accessibility Insights
- Browser developer tools
- HTML validation tools

Automated scans help identify common issues but cannot prove full conformance.

### Manual checks

- Keyboard-only navigation
- Visible focus
- Heading and landmark navigation
- Form labels and error handling
- Dialog and menu behavior
- Zoom and reflow
- Contrast and non-color cues
- Reduced-motion behavior
- Screen-reader announcements
- Captions and media controls

### Assistive technology checks

Where practical, test representative combinations such as:

- NVDA with Firefox or Chrome on Windows
- VoiceOver with Safari on macOS or iOS
- TalkBack with Chrome on Android

Record the browser, operating system, assistive technology and test scenario. Do not claim compatibility with a combination that has not been tested.

---

## 20. Accessibility defect reporting

Each defect should include:

- Page URL and component
- WCAG criterion or applicable requirement, if identified
- Steps to reproduce
- Expected behavior
- Actual behavior
- Browser, device and assistive technology
- Screenshot or recording where useful
- Severity and user impact
- Recommended remediation
- Retest result

Prioritize defects that block navigation, form completion, authentication, purchasing or access to essential content.

Do not label every accessibility issue as the same severity. Evaluate the actual impact and scope.

---

## 21. Accessibility release checklist

### Structure and content

- [ ] Page title is meaningful.
- [ ] Heading hierarchy is logical.
- [ ] Landmarks and main content are identified.
- [ ] Images have appropriate alternatives.
- [ ] Links have meaningful purpose.
- [ ] Tables use appropriate headers and structure.

### Interaction

- [ ] All functionality works with a keyboard.
- [ ] Focus is visible and logical.
- [ ] No keyboard traps exist.
- [ ] Menus, accordions, tabs and dialogs work accessibly.
- [ ] Focus is managed correctly in overlays and route changes.
- [ ] Controls have accessible names.

### Visual and responsive

- [ ] Text and UI contrast have been checked.
- [ ] Color is not the only way information is conveyed.
- [ ] Text enlargement and zoom are usable.
- [ ] Reflow works at narrow viewport widths.
- [ ] Touch targets and spacing are appropriate.
- [ ] Reduced-motion preferences are respected.

### Forms and media

- [ ] Inputs have labels and instructions.
- [ ] Errors are identified and explained.
- [ ] Dynamic status messages are announced where needed.
- [ ] Captions/transcripts are available as applicable.
- [ ] Media controls are keyboard accessible.

### Verification

- [ ] Automated scan completed.
- [ ] Manual keyboard review completed.
- [ ] Representative screen-reader checks completed where practical.
- [ ] Critical defects resolved or formally documented.
- [ ] Third-party limitations recorded.
- [ ] Results and tested combinations documented.

---

## 22. Claude Code implementation instructions

When asked to build, redesign or audit a website:

1. Read the project `CLAUDE.md` and applicable UI/UX, frontend, QA and security standards.
2. Query Graphify for existing components, routes, design decisions and known accessibility constraints.
3. Inspect the actual implementation before changing it.
4. Identify interactive components and critical user journeys.
5. Use semantic HTML and established accessible component patterns.
6. Preserve existing content and functionality unless the task explicitly authorizes changes.
7. Add accessible labels, keyboard behavior, focus management and state announcements where required.
8. Respect reduced-motion preferences.
9. Run automated accessibility checks.
10. Perform manual keyboard and responsive checks.
11. Test representative assistive technology combinations when available.
12. Report what was tested, what passed, what failed and what remains unverified.
13. Update project status and Graphify with verified findings.

### Stop and clarify when

- The required accessibility conformance target is not specified and materially affects the work.
- A proposed change removes essential content or interaction.
- A third-party widget cannot be made accessible within the available integration.
- A requested animation or interaction conflicts with keyboard or reduced-motion needs.
- A legal or contractual compliance claim is requested without sufficient audit evidence.

Never claim a website is fully WCAG compliant based only on Lighthouse, an automated scan or visual inspection.

---

## 23. Definition of done

Accessibility work is complete when:

- Semantic structure is meaningful.
- Essential interactions are keyboard operable.
- Focus is visible and managed appropriately.
- Text, controls and content are perceivable.
- Forms provide accessible instructions and errors.
- Responsive layouts remain usable at zoom and narrow widths.
- Motion respects user preferences.
- Automated and manual checks have been performed.
- Critical barriers are resolved or transparently documented.
- Test scope, limitations and results are recorded.

**Core principle:** Accessibility is successful when people with different abilities can complete the same essential website tasks with clarity, independence and dignity.
