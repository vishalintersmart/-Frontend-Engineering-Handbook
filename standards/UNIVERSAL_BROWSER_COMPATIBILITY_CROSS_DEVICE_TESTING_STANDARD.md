# Universal Browser Compatibility & Cross-Device Testing Standard

**Document type:** Reusable browser, device and responsive compatibility engineering standard  
**Applies to:** HTML websites, WordPress websites, React, Next.js and other browser-based applications  
**Purpose:** Verify that a website renders, behaves and remains accessible across supported browsers, operating systems, devices, viewport sizes and input methods.

---

## 1. Objective

A website is not complete because it works in one desktop browser.

Compatibility testing must verify:

- Visual consistency across supported browsers.
- Correct behavior across desktop, tablet and mobile.
- Functional navigation, forms, controls and interactions.
- Responsive layouts at expected viewport sizes.
- Touch, mouse, keyboard and trackpad interactions.
- Correct loading of fonts, images, icons, video and other assets.
- No browser-specific JavaScript or CSS failures.
- Acceptable performance and accessibility across devices.

Do not assume that a website working in Chrome proves compatibility with Safari, Firefox, Edge or mobile browsers.

---

## 2. Establish the support matrix

Before testing, identify the actual target audience and supported environments.

Record:

- Supported desktop browsers.
- Supported mobile browsers.
- Supported operating systems.
- Minimum supported browser versions, if specified.
- Required tablet support.
- Required device orientations.
- Whether older devices or browsers are in scope.
- Any known exclusions approved by the project owner.

### Suggested baseline matrix

Adapt this matrix to the project's audience and support requirements. It is a starting point, not a guarantee that every listed environment is required for every project.

| Environment | Browser | Primary coverage |
|---|---|---|
| Windows desktop | Chrome | Main desktop behavior |
| Windows desktop | Edge | Chromium compatibility and browser-specific behavior |
| Windows desktop | Firefox | Gecko rendering and interaction |
| macOS desktop | Safari | WebKit rendering and behavior |
| macOS desktop | Chrome | Chromium on macOS |
| iPhone | Safari | iOS touch and WebKit behavior |
| Android phone | Chrome | Android touch and responsive behavior |
| iPad/tablet | Safari or Chrome | Tablet layout, orientation and touch |
| Android tablet | Chrome | Tablet layout and touch |

Important: iOS browsers use Apple's WebKit browser engine requirements. Do not assume that installing a different browser on iOS gives the same engine coverage as desktop Chrome or Firefox.

---

## 3. Test environments and evidence

Use real devices where practical. Browser emulation is useful for viewport and layout checks but does not fully reproduce device hardware, browser behavior, touch input, virtual keyboards or operating-system UI.

For each test, record:

- Device or emulator.
- Operating system and version.
- Browser and version.
- Viewport dimensions.
- Orientation.
- Date of test.
- Page or route tested.
- Test steps.
- Expected result.
- Actual result.
- PASS, FAIL or BLOCKED.
- Screenshot, recording or console evidence for failures.

Do not claim that a device or browser was tested when only a different environment was used.

---

## 4. Responsive viewport coverage

Test the website at the actual breakpoints defined by the project. Also test intermediate widths to detect layout failures between breakpoints.

Suggested viewport samples:

| Layout category | Example viewport width |
|---|---:|
| Small mobile | 320 px |
| Common mobile | 360 px |
| Large mobile | 390 px |
| Wide mobile | 430 px |
| Small tablet | 600 px |
| Tablet portrait | 768 px |
| Tablet landscape / small laptop | 1024 px |
| Laptop | 1280 px |
| Desktop | 1440 px |
| Wide desktop | 1920 px |

These are test samples, not mandatory CSS breakpoints.

Check:

- No unintended horizontal scrolling.
- No clipped content.
- No overlapping elements.
- No broken grid or flex layouts.
- No text colliding with icons or controls.
- No oversized or distorted images.
- No navigation wrapping unexpectedly.
- No fixed-width components exceeding the viewport.
- No footer or modal extending beyond the screen.
- No unexpected whitespace or missing sections.
- No sticky element covering important content.

Test widths immediately above and below the project's breakpoints.

---

## 5. Desktop browser testing

For each supported desktop browser, verify:

### Visual rendering

- [ ] Header, navigation and footer render correctly.
- [ ] Typography, font weights and line heights are consistent.
- [ ] Font files load without fallback errors.
- [ ] Images, SVGs and icons render correctly.
- [ ] Layout dimensions and spacing remain correct.
- [ ] CSS gradients, shadows, borders and filters render acceptably.
- [ ] Sticky and fixed elements behave correctly.
- [ ] Modals, dropdowns and overlays are positioned correctly.
- [ ] No unexpected browser-specific scrollbars or overflow.

### Functionality

- [ ] Navigation links work.
- [ ] Dropdown menus open and close.
- [ ] Buttons trigger the correct action.
- [ ] Forms validate and submit.
- [ ] Accordions and tabs work.
- [ ] Carousels and sliders work.
- [ ] Search and filtering work where present.
- [ ] Downloads and external links work.
- [ ] Browser back and forward navigation work.
- [ ] Keyboard interaction remains functional.

### Browser diagnostics

Inspect:

- Console errors and warnings.
- Failed network requests.
- Missing fonts, images and scripts.
- JavaScript exceptions.
- CSS parsing or unsupported-property issues.
- CORS and mixed-content errors where applicable.
- Failed API requests.
- Deprecated APIs relevant to the project.

Separate genuine website defects from harmless browser or extension warnings. Do not report unrelated extension errors as application defects.

---

## 6. Mobile browser testing

Test on supported mobile operating systems and browsers.

### Layout and readability

- [ ] Content fits the viewport.
- [ ] No horizontal overflow.
- [ ] Text is readable without unintended zoom.
- [ ] Buttons and links have usable touch targets.
- [ ] Navigation works at mobile widths.
- [ ] Images preserve aspect ratio.
- [ ] Cards and columns stack correctly.
- [ ] Sticky elements do not cover content.
- [ ] Cookie notices and banners do not block essential controls.
- [ ] Modals fit within the visible screen area.
- [ ] Footer content remains accessible.

### Touch behavior

- [ ] Tap targets respond reliably.
- [ ] No interaction depends only on hover.
- [ ] Menus can be opened and dismissed by touch.
- [ ] Swiping does not accidentally activate nearby controls.
- [ ] Carousels support expected touch gestures.
- [ ] Forms remain usable with the virtual keyboard.
- [ ] Page scrolling remains natural.
- [ ] Fixed controls do not interfere with system gestures.

### Mobile browser behavior

- [ ] Address-bar expansion/collapse does not break viewport sizing.
- [ ] Sticky and fixed elements behave correctly.
- [ ] `100vh`-dependent sections do not become unusable.
- [ ] Safe-area insets are respected where required.
- [ ] Orientation changes do not break layout.
- [ ] Virtual keyboard does not hide the active field or submit button.
- [ ] Telephone, email and URL links use appropriate behavior.
- [ ] Browser back behavior is correct.

Use modern viewport units such as `dvh` or safe-area environment variables only when supported by the project's browser requirements and when they solve a verified issue. Provide suitable fallbacks where needed.

---

## 7. Tablet and orientation testing

Tablets can expose layout problems that do not appear on phones or desktop.

Test:

- Portrait and landscape.
- Navigation behavior at intermediate widths.
- Two-column and multi-column layouts.
- Sidebar and sticky panel behavior.
- Touch interactions.
- Modal dimensions.
- Tables and data-heavy sections.
- Image and video sizing.
- Breakpoints around tablet-to-desktop transitions.

Do not treat a tablet as simply a larger phone or a smaller laptop. Verify the intended tablet layout.

---

## 8. CSS and rendering compatibility

Review the CSS features used by the project.

Check:

- Flexbox and Grid behavior.
- Positioning and stacking contexts.
- `position: sticky` and fixed positioning.
- Viewport units.
- Container queries, if used.
- CSS custom properties.
- `clamp()` and responsive typography.
- `aspect-ratio`.
- `object-fit` and `object-position`.
- Filters, masks and blend modes.
- Backdrop filters.
- Transforms and 3D transforms.
- Scroll snapping.
- Smooth scrolling.
- Focus-visible styling.
- Form control appearance.
- Pseudo-elements and generated content.

Use feature detection and progressive enhancement when a feature is not guaranteed in the supported browser matrix.

Do not add vendor prefixes blindly. Check actual target support and use an appropriate build tool such as the project's configured Autoprefixer/Browserslist workflow when available.

---

## 9. JavaScript and browser API compatibility

Check the JavaScript features and browser APIs used by the project.

- Confirm the build target and Browserslist configuration.
- Confirm required transpilation and polyfills, if any.
- Avoid assuming every modern API exists in every supported browser.
- Use feature detection where appropriate.
- Handle rejected promises and failed network requests.
- Handle unavailable browser APIs gracefully.
- Check event handling and passive listeners.
- Check storage and cookie behavior.
- Check history and URL APIs.
- Check clipboard, geolocation, camera or other permission-based APIs when used.
- Verify file uploads and downloads.
- Verify third-party scripts and widgets.

Do not add polyfills for APIs the project does not use or browsers it does not support.

---

## 10. Fonts, media and asset compatibility

Verify:

- Web fonts load from the correct origin.
- Font formats are appropriate for the support matrix.
- Font weights map to the intended files.
- Fallback font stacks are sensible.
- SVGs render in all supported browsers.
- SVG external references and filters work where used.
- Images use correct formats and dimensions.
- Lazy-loaded images appear at the expected time.
- Video formats and poster images work.
- Audio controls work where present.
- Background images do not disappear due to unsupported CSS.
- No mixed-content or CORS failures occur.

Test font loading under slower network conditions because delayed font loading can change line breaks and layout.

---

## 11. Forms and input compatibility

Test every form in each relevant browser category.

- Text, email, telephone, number and URL fields.
- Date and time inputs.
- Select menus.
- Checkboxes and radio buttons.
- File upload controls.
- Required-field validation.
- Custom validation messages.
- Error and success states.
- Autocomplete and autofill.
- Password manager behavior where relevant.
- Virtual keyboard behavior on mobile.
- Form submission and server response.
- Spam protection and CAPTCHA behavior where configured.

Native form controls may look different across browsers. If custom styling is used, ensure it remains usable, accessible and recognizable.

---

## 12. Animation and interaction compatibility

For websites using CSS animation, GSAP, ScrollTrigger, Lenis, Anime.js or other motion libraries:

- Confirm the animation library loads correctly.
- Check for unsupported or inconsistent browser behavior.
- Verify scroll triggers and pinning.
- Verify smooth scrolling does not break anchors or browser history.
- Check touch scrolling and trackpad behavior.
- Check sticky elements and fixed headers.
- Check reduced-motion behavior.
- Check animation cleanup after route changes.
- Check responsive animation variants.
- Check dynamic content and delayed image/font loading.
- Ensure essential content remains visible if animation scripts fail.

Follow the project's Frontend Animation & Motion Engineering Standard for implementation details.

---

## 13. WordPress-specific compatibility

For WordPress websites, test the public frontend and administration workflows separately.

### Frontend

- [ ] All templates render in supported browsers.
- [ ] Navigation and dropdowns work.
- [ ] ACF-driven sections render correctly.
- [ ] Empty optional fields do not break layouts.
- [ ] Images and responsive image sources load.
- [ ] Forms and embedded services work.
- [ ] Theme scripts do not conflict with plugins.
- [ ] Cookie, consent and analytics tools behave correctly.

### WordPress administration

- [ ] Login and dashboard are usable.
- [ ] ACF fields display and save correctly.
- [ ] Repeaters and flexible content controls work.
- [ ] Media selection and upload work.
- [ ] Menu editing works.
- [ ] Preview and publish workflows work.
- [ ] Admin forms and notices render correctly.
- [ ] No JavaScript errors prevent content editing.

When the project is an HTML-to-WordPress conversion, preserve the approved source design and follow the dedicated HTML-to-WordPress Conversion & ACF Pro Engineering Standard.

---

## 14. React and Next.js compatibility

For React and Next.js projects, additionally verify:

- Production build behavior.
- Server rendering and hydration.
- Client-side navigation.
- Direct loading of nested routes.
- Refreshing nested routes.
- Browser back and forward navigation.
- Dynamic imports and lazy-loaded components.
- Error boundaries and loading states.
- Form behavior and API calls.
- Responsive components and conditional layouts.
- Browser-only APIs are not accessed during server rendering.
- No hydration warnings or uncaught runtime exceptions.

Test the production build in supported browsers. Development mode alone is not sufficient.

---

## 15. Third-party services and embedded content

Check compatibility for all external services used by the website:

- Maps.
- Video embeds.
- Payment gateways.
- CAPTCHA.
- Analytics and tag managers.
- Chat widgets.
- Booking tools.
- CRM forms.
- Social embeds.
- Authentication providers.
- External APIs.

Verify:

- Correct loading and display.
- Cookie/consent requirements.
- Popup and redirect behavior.
- Mobile layout.
- Failure and timeout states.
- Cross-origin restrictions.
- Browser privacy protections.
- Fallback behavior when a service is blocked.

Do not treat a third-party outage as a frontend defect without evidence. Record the dependency and the observed failure separately.

---

## 16. Browser privacy and storage behavior

Where the application uses cookies, local storage, session storage or IndexedDB:

- Verify required functionality when storage is unavailable or restricted.
- Check consent-dependent storage.
- Check secure cookie attributes on production HTTPS.
- Check cross-site cookie restrictions where relevant.
- Check session expiry and logout.
- Check private browsing behavior where in scope.
- Avoid storing secrets in browser storage.
- Provide a useful error or fallback when persistence is unavailable.

Do not assume that third-party cookies or cross-site storage will always be available.

---

## 17. Performance across devices

A page that is fast on a powerful desktop may be slow on a mid-range phone.

Evaluate:

- Initial page load.
- Largest Contentful Paint.
- Interaction to Next Paint.
- Cumulative Layout Shift.
- JavaScript execution.
- Image and font loading.
- Long tasks.
- Scroll smoothness.
- Animation frame stability.
- Network request count and size.

Test at representative network and device conditions where tools allow.

Do not fabricate PageSpeed or Core Web Vitals results. Record the test URL, date, device mode and actual result.

---

## 18. Cross-browser regression testing

After a compatibility fix:

1. Reproduce the original defect.
2. Identify the browser-specific cause.
3. Implement the smallest safe correction.
4. Retest the affected browser.
5. Retest the same component in other supported browsers.
6. Retest responsive widths.
7. Check for new console or network errors.
8. Record evidence and the final status.

Avoid browser-specific hacks unless a verified compatibility issue requires them. Document why the workaround exists and which browsers it affects.

---

## 19. Defect classification

Use consistent severity.

| Severity | Meaning | Example |
|---|---|---|
| Critical | Core functionality unavailable or major data/security impact | Site unusable in a supported browser; form/payment flow cannot complete |
| High | Major feature or important layout broken | Navigation unusable; key content inaccessible |
| Medium | Noticeable defect with a workaround | Card layout breaks at a supported width |
| Low | Minor visual or interaction inconsistency | Small spacing or icon difference |

Each defect should include:

- Unique defect ID.
- Page or route.
- Browser, version and operating system.
- Device and viewport.
- Steps to reproduce.
- Expected result.
- Actual result.
- Severity and priority.
- Screenshot or recording.
- Console/network evidence where relevant.
- Retest status.

---

## 20. Universal browser test execution template

Use this structure for each project.

### Environment

- Project:
- Test URL/build:
- Test date:
- Tester:
- Browser:
- Browser version:
- Operating system:
- Device:
- Viewport:
- Orientation:

### Test result

| Test ID | Page/component | Test scenario | Expected result | Actual result | Status | Evidence/defect |
|---|---|---|---|---|---|---|
| COMP-001 | Header | Navigation renders | No overlap or clipping | | | |
| COMP-002 | Header | Menu interaction | Opens and closes correctly | | | |
| COMP-003 | Hero | Responsive layout | Content fits viewport | | | |
| COMP-004 | Forms | Validation and submit | Correct feedback and submission | | | |
| COMP-005 | Footer | Links and layout | Links work; no overflow | | | |

Status values: `PASS`, `FAIL`, `BLOCKED`, `N/A`.

### Summary

- Browsers tested:
- Devices tested:
- Viewports tested:
- Total cases:
- Passed:
- Failed:
- Blocked:
- Not applicable:
- Critical/high defects:
- Outstanding limitations:
- Overall result: `PASS` / `PASS WITH ISSUES` / `FAIL`

---

## 21. Claude Code execution instructions

When asked to perform browser compatibility or responsive testing:

1. Read the project `CLAUDE.md` and applicable QA, UI/UX, accessibility, performance and security standards.
2. Query Graphify for supported browsers, target audience, known compatibility defects and previous test results.
3. Inspect the project's responsive breakpoints, CSS, JavaScript, build configuration and browser support policy.
4. Identify the actual environments available for testing.
5. Use browser automation and developer tools where available.
6. Do not claim real-device coverage from viewport emulation.
7. Test representative desktop, mobile and tablet environments.
8. Test all critical routes and interactions, not just the homepage.
9. Capture screenshots and logs for reproducible failures.
10. Separate product defects from browser extensions, third-party outages and environment limitations.
11. Fix only within the approved scope; do not redesign the site during compatibility testing.
12. Retest affected browsers and perform cross-browser regression.
13. Produce a PASS/FAIL/BLOCKED/N/A report with evidence.
14. Update project status and Graphify with verified findings.

### If a browser or device is unavailable

- State exactly what could not be tested.
- Do not infer that it passes.
- Use an available equivalent only as supplementary evidence.
- Mark the untested environment as `BLOCKED` or `NOT TESTED`.
- Recommend the next practical verification step.

---

## 22. Definition of done

Cross-browser and device testing is complete when:

- The supported browser/device matrix is documented.
- All critical pages and workflows have been tested.
- Responsive behavior is verified at relevant widths.
- Desktop, mobile and tablet interactions work as expected.
- Browser-specific rendering and JavaScript issues are resolved or documented.
- Forms, navigation, media and third-party integrations are verified.
- Accessibility and reduced-motion behavior remain intact.
- No unacceptable performance regression is introduced.
- Defects include reproducible steps and evidence.
- Untested environments and limitations are explicitly disclosed.
- The final report contains accurate PASS/FAIL/BLOCKED/N/A statuses.
- Project status and Graphify reflect verified results.

**Core principle:** A website is ready only when it works reliably in the browsers and devices it claims to support—not merely in the developer's browser.
