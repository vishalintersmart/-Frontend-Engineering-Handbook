# Universal UI/UX & Design Engineering Standard

**Document type:** Reusable design and frontend quality standard  
**Applies to:** Marketing websites, SaaS products, dashboards, portals, admin panels, landing pages and web applications  
**Primary objective:** Deliver deliberate, usable, accessible, responsive and production-ready interfaces that feel designed by experienced product and visual designers.

---

## 1. Purpose and design philosophy

Every interface must solve the user's problem clearly while expressing the product's identity.

The design must be:

- **Purposeful:** Every visual element has a reason to exist.
- **Clear:** Users can understand hierarchy, actions and status quickly.
- **Consistent:** Components, spacing, typography and interaction patterns follow a coherent system.
- **Distinctive:** The interface has a recognizable visual point of view rather than a generic template appearance.
- **Usable:** Common tasks are easy to discover and complete.
- **Accessible:** Content and controls work for a broad range of users and input methods.
- **Responsive:** Layouts are intentionally designed for different screen sizes.
- **Maintainable:** Design decisions are implemented through reusable tokens and components.

A visually attractive screen is not successful if the workflow is confusing, the content is hard to read or the interface breaks at real device sizes.

---

## 2. Mandatory design discovery before implementation

Do not start by immediately generating JSX, HTML or CSS.

### Step 1 — Understand the product and users

Inspect:

- Product purpose and target users
- Main user journeys
- Information architecture
- Existing pages and components
- Content hierarchy and terminology
- Existing brand guidelines
- Technical stack and design constraints
- Accessibility and responsive requirements

Identify the primary task each page should help the user complete.

### Step 2 — Review design references

For SaaS dashboards, login pages, checkout flows and product interfaces, tell the owner:

**“Look up Refero for SaaS dashboard / login / checkout references.”**

The owner may provide selected references. Study those references before deciding the visual direction.

Useful reference sources:

- Refero — https://refero.design/
- Navbar Gallery — https://www.navbar.gallery/
- Supahero — https://supahero.io/
- CTA Gallery — https://www.cta.gallery/
- Footer Design — https://www.footer.design/
- 3D Icons — https://3dicons.co/
- Scrolltide — https://www.scrolltide.co/
- Styles Refero — https://styles.refero.design/

Use each source for its relevant purpose. Do not assume every reference is appropriate for every project.

### Step 3 — Extract design principles

For every selected reference, identify:

- Layout and composition
- Visual hierarchy
- Typography and type scale
- Spacing rhythm
- Color relationships
- Component shape and density
- Navigation and interaction patterns
- Responsive behavior
- Motion and transitions
- What makes the design distinctive

Use the principles, not a pixel-for-pixel copy. Respect licenses and intellectual property.

### Step 4 — Define a visual direction

Before building a full page, establish:

- Design concept
- Brand and color direction
- Typography
- Grid and spacing system
- Component style
- Surface, border and shadow treatment
- Icon and illustration style
- Motion principles
- Responsive approach

For substantial redesigns, create a representative section or key screen first and review it before extending the system.

---

## 3. Avoid generic AI-generated interfaces

The interface must not look like a default AI-generated template.

### Patterns to avoid by default

- Unnecessary eyebrow labels or tiny uppercase badges above every heading
- Repeating the same rounded-card layout across every section
- Excessive gradients, glows and neon accents
- Purple/blue gradients used without brand justification
- Glassmorphism applied to unrelated components
- Too many pills, tags and decorative badges
- Excessive shadows and floating surfaces
- Generic hero sections with an oversized headline and random dashboard mockup
- Repetitive three-column feature grids
- Arbitrary icons used as decoration
- Too many font families or inconsistent typography
- Randomly rounded corners without a system
- Large empty areas that do not support hierarchy
- Overuse of centered text and centered cards
- Excessive animations that do not improve understanding
- Fake charts, metrics, avatars, logos or testimonials
- Components that look attractive individually but do not form a coherent product

These are not absolute bans. Use a pattern only when it serves the product, content and interaction.

### Better design decisions

- Use varied but coherent layouts.
- Let content determine the composition.
- Use whitespace to establish hierarchy.
- Use typography as a primary design tool.
- Use color selectively to communicate meaning.
- Give important actions clear visual priority.
- Use borders, surfaces and shadows consistently.
- Create visual interest through composition, contrast, imagery and rhythm rather than decoration alone.
- Design meaningful empty, loading, error and success states.
- Ensure the interface feels like one product, not a collection of unrelated templates.

---

## 4. Design system foundation

Create a lightweight design system before building many pages.

### Design tokens

Define reusable tokens for:

- Brand colors
- Neutral/background colors
- Semantic colors (success, warning, error, information)
- Typography families and weights
- Font sizes and line heights
- Spacing scale
- Container widths
- Grid/gutter sizes
- Border widths and colors
- Corner radii
- Shadows and elevation
- Focus rings
- Motion durations and easing
- Breakpoints

Use CSS custom properties, Sass variables, theme variables or the framework's supported token system.

Example:

```css
:root {
  /* Color */
  --color-brand: #2457d6;
  --color-text: #172033;
  --color-muted: #667085;
  --color-surface: #ffffff;
  --color-background: #f7f8fa;
  --color-border: #e5e7eb;
  --color-success: #16834a;
  --color-warning: #a45b08;
  --color-danger: #c52d3a;

  /* Typography */
  --font-body: "Inter", sans-serif;
  --font-heading: "Inter", sans-serif;
  --text-xs: 0.75rem;
  --text-sm: 0.875rem;
  --text-base: 1rem;
  --text-lg: 1.125rem;
  --text-xl: 1.25rem;

  /* Layout */
  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-3: 0.75rem;
  --space-4: 1rem;
  --space-6: 1.5rem;
  --space-8: 2rem;

  /* Shape */
  --radius-sm: 0.375rem;
  --radius-md: 0.625rem;
  --radius-lg: 1rem;
}
```

This is an example foundation, not a mandatory color or token choice. Choose values based on the project's actual brand.

### Token rules

- Avoid scattered hard-coded values for repeated design decisions.
- Do not create a token for every one-off value.
- Keep semantic names meaningful.
- Ensure dark and light themes use the same semantic roles where both are required.
- Test token changes across all affected components.

---

## 5. Typography

Typography must create hierarchy, readability and brand character.

### Requirements

- Choose fonts that suit the product and support required languages.
- Use a deliberate heading and body font pairing; one family may be sufficient.
- Define a consistent type scale.
- Set appropriate line height and line length.
- Use weight and size to distinguish hierarchy, not color alone.
- Avoid overly small secondary text.
- Avoid long all-uppercase text.
- Avoid excessive letter spacing.
- Prevent clipping and awkward wrapping.
- Use fluid sizing where useful, such as CSS `clamp()`.
- Check actual font loading and fallback behavior.
- Confirm font licensing and language glyph coverage.

Example fluid type:

```css
.page-title {
  font-size: clamp(2rem, 4vw, 3.75rem);
  line-height: 1.08;
  letter-spacing: -0.035em;
}
```

Do not apply the same type scale blindly to every project. Match the typography to the product's content density and identity.

---

## 6. Layout, spacing and composition

### Layout principles

- Use a consistent content container and grid.
- Establish a predictable spacing rhythm.
- Align elements intentionally.
- Use CSS Grid and Flexbox for structural layouts.
- Use absolute positioning only for overlays or genuinely positioned decorative elements.
- Avoid fixed heights for content sections unless the design requires them.
- Use `min-height` carefully.
- Let content grow naturally.
- Prevent overlap between text, media and controls.
- Keep related content visually grouped.
- Use different compositions where they improve storytelling or task completion.

### Responsive spacing

Use fluid spacing where appropriate. Test at intermediate widths, not only at common device presets.

Avoid:

- Arbitrary large gaps
- Inconsistent padding between similar sections
- Fixed margins that break at narrower widths
- Content touching viewport edges
- Overly narrow text columns
- Large empty sections created to imitate a reference without considering the actual content

---

## 7. Color and surfaces

- Establish primary, neutral and semantic color roles.
- Use brand colors consistently.
- Reserve strong colors for meaningful emphasis and actions.
- Maintain readable text/background contrast.
- Use neutral surfaces to support information hierarchy.
- Apply borders and shadows consistently.
- Do not use color as the only way to communicate status.
- Ensure hover, focus, active, disabled and error states remain distinguishable.
- Test all relevant themes and states.

For data-heavy dashboards, prioritize legibility and state recognition over decorative color.

---

## 8. Components and interaction patterns

Build reusable components based on actual repeated patterns.

Common components include:

- Buttons and icon buttons
- Inputs, selects and textareas
- Form field groups
- Navigation and dropdowns
- Tabs and accordions
- Cards and data panels
- Tables and pagination
- Modals and drawers
- Alerts, toasts and status indicators
- Breadcrumbs
- Search and filters
- Empty, loading, error and success states
- Charts and data visualizations
- Footer and CTA sections

### Component requirements

Every interactive component must define:

- Default state
- Hover state
- Focus-visible state
- Active/pressed state
- Disabled state
- Loading state where applicable
- Error/success state where applicable
- Keyboard behavior
- Responsive behavior

Do not create multiple slightly different components for the same purpose without a documented reason.

### Buttons and links

- Use links for navigation.
- Use buttons for actions.
- Make the primary action visually clear.
- Provide clear labels.
- Prevent accidental duplicate submission.
- Ensure interactive targets are usable on touch devices.
- Do not make decorative containers look clickable.

### Forms

Follow the project's dedicated field-validation checklist and QA standard. Do not invent weaker validation rules.

- Associate every field with a visible or accessible label.
- Provide clear required/optional indication.
- Validate on the server as well as the client.
- Explain errors in actionable language.
- Preserve user-entered values after recoverable errors.
- Show submission/loading/success/failure states.
- Prevent duplicate submissions.
- Provide accessible error announcements.
- Never trust client-side validation alone.

---

## 9. SaaS dashboards and admin portals

Dashboard design must optimize frequent tasks, information density and decision-making.

### Information architecture

- Identify the primary user roles and permissions.
- Group navigation by user task, not by backend module names.
- Make the current location clear.
- Keep high-frequency actions easy to reach.
- Avoid excessive navigation depth.
- Show only information relevant to the user's role.
- Use progressive disclosure for advanced or infrequent controls.

### Dashboard layout

- Establish a clear page title and context.
- Prioritize the most useful metrics and actions.
- Use cards only when they represent meaningful groups of information.
- Avoid turning every label, number or section into a card.
- Keep table layouts readable and usable.
- Provide search, sorting and filters when they solve a real need.
- Support empty, loading, error and populated states.
- Use consistent date, number and currency formatting.
- Make data freshness and status clear where relevant.

### Role-based experiences

- Design around actual permissions.
- Do not expose controls that a user cannot use.
- Enforce permissions on the server/API, not only by hiding frontend elements.
- Make approval and destructive workflows clear.
- Provide confirmation for consequential actions.
- Keep audit-relevant actions traceable where required.

### Data visualization

- Use a chart only when it improves understanding.
- Label axes, units, legends and time ranges.
- Avoid misleading scales or invented data.
- Provide accessible summaries or tabular alternatives where appropriate.
- Ensure charts remain readable on mobile.

---

## 10. Landing pages and marketing websites

- Establish a clear value proposition above the fold.
- Make the primary CTA easy to identify.
- Use authentic product imagery and approved brand assets.
- Organize content into a persuasive narrative.
- Vary section composition while maintaining consistency.
- Use testimonials, logos and metrics only when verified and approved.
- Make navigation and footer useful, not decorative.
- Avoid repetitive feature-card sections.
- Ensure mobile layouts preserve the message and conversion path.
- Optimize images and media for performance.

A hero should communicate what the product is, who it helps and why it matters. Do not rely on visual effects to compensate for unclear copy.

---

## 11. Responsive design

Responsive behavior is a design requirement, not a final CSS patch.

Test at:

- Large desktop
- Standard desktop
- Small laptop
- Tablet landscape
- Tablet portrait
- Large mobile
- Small mobile
- Intermediate widths where layout transitions occur

Also test browser zoom at 75%, 80%, 90%, 100%, 110%, 125% and 150% for projects covered by the HTML master checklist.

### Responsive rules

- Avoid horizontal overflow.
- Reflow navigation intentionally.
- Stack or transform layouts based on content priority.
- Keep text readable and buttons usable.
- Reposition images without losing their subject.
- Avoid fixed-width content that exceeds the viewport.
- Ensure tables have a deliberate mobile strategy.
- Avoid hiding important functionality without an alternative.
- Check dialogs, menus and dropdowns within viewport bounds.
- Test touch, keyboard and pointer interactions.

Do not merely shrink the desktop layout. Design a useful mobile experience.

---

## 12. Accessibility

Target WCAG 2.2 AA where applicable.

- Use semantic HTML.
- Maintain logical heading order.
- Associate labels with form controls.
- Provide meaningful alt text; decorative images should use empty alt text.
- Ensure keyboard access to all interactive functionality.
- Show visible focus indicators.
- Maintain sufficient contrast.
- Do not rely on color alone.
- Provide accessible names for icon-only controls.
- Use correct button and link semantics.
- Make dialogs and menus keyboard operable.
- Respect reduced-motion preferences.
- Ensure content remains usable with zoom and text resizing.
- Announce dynamic errors and status changes appropriately.

Accessibility must be considered during component design, not added only after visual completion.

---

## 13. Motion and interaction design

Motion should communicate state, guide attention or add meaningful character.

### Tool selection

Use only what the project needs:

- Ponytail — simplicity and implementation discipline; follow its installed documentation.
- Impeccable — design critique and interface refinement when available.
- GSAP — precise timelines and complex coordinated animation.
- ScrollTrigger — scroll-linked sequences when justified.
- Lenis — smooth scrolling when it genuinely improves the experience.
- Anime.js — suitable lightweight animation cases.
- CSS transitions/animations — preferred for simple state changes.
- Framer Motion — where appropriate in compatible React projects.

### Rules

- Verify the skill/library is installed before using it.
- Do not install multiple libraries for overlapping effects without a reason.
- Avoid motion that blocks interaction or causes layout shift.
- Respect `prefers-reduced-motion`.
- Keep keyboard and touch experiences functional.
- Ensure scroll-linked animation behaves correctly on mobile and resize.
- Avoid initializing animation systems more than once.
- Clean up listeners, observers and animation instances.
- Test performance and browser compatibility.

---

## 14. Icons, illustrations and imagery

- Use one coherent icon family or a deliberately compatible set.
- Maintain consistent stroke weight, size and alignment.
- Do not mix unrelated icon styles.
- Use 3D icons only when they support the visual direction.
- Use authentic product imagery where possible.
- Avoid generic stock imagery that weakens the brand.
- Optimize image formats, dimensions and loading.
- Prevent layout shift by reserving image dimensions.
- Provide appropriate alt text.
- Verify asset licensing and source.

Never use an icon as a substitute for a clear label when the meaning is not universally understood.

---

## 15. Design implementation by technology

### HTML / Sass

- Use semantic HTML.
- Keep structure, styling and behavior separated.
- Follow the project's Sass architecture and naming conventions.
- Use design tokens and reusable components.
- Compile Sass to production CSS.
- Avoid large inline styles and duplicated selectors.
- Keep JavaScript modular and scoped.

### React / Next.js

- Use reusable, composable components.
- Follow the project's routing and rendering architecture.
- Use the selected component system consistently.
- Use shadcn/ui where compatible and useful.
- Customize components to the product's design system; do not leave the default library appearance untouched.
- Avoid unnecessary client components and state.
- Keep server/client boundaries deliberate.
- Ensure accessible component behavior.
- Prevent hydration errors and layout shifts.

### WordPress

- Keep presentation, content and business logic appropriately separated.
- Build reusable templates and blocks where justified.
- Use the agreed theme architecture.
- Avoid editing vendor/core files.
- Ensure frontend components work with real CMS content, including long, short and missing content.
- Preserve editor usability and responsive behavior.

---

## 16. Figma and design handoff

When Figma is part of the workflow:

- Inspect the actual design file and relevant components.
- Identify frames, variants, tokens and constraints.
- Confirm the intended responsive behavior.
- Use the project's established design system.
- Preserve approved content and interactions.
- Identify ambiguities before implementation.
- Compare implementation against the source design.
- Record intentional deviations and obtain approval for material changes.

Do not claim pixel-perfect implementation without a measured comparison. Figma screenshots alone may not communicate responsive rules, interaction states or component behavior.

---

## 17. Design review and iteration

Use a structured review rather than saying only that a page “looks good.”

Review these dimensions:

1. Visual hierarchy
2. Brand consistency
3. Layout and spacing
4. Typography
5. Color and contrast
6. Component consistency
7. Interaction clarity
8. Content readability
9. Responsive behavior
10. Accessibility
11. Performance
12. Distinctiveness and polish

For each issue:

- Describe the visible problem.
- Explain its impact.
- Identify the affected page/component.
- Recommend a specific correction.
- Verify the result after implementation.

When asked to redesign a page while preserving content or functionality, do not silently rewrite content, change business logic, remove fields or alter workflows.

---

## 18. Design QA checklist

### Before implementation

- [ ] Product and users understood.
- [ ] Existing pages/components inspected.
- [ ] Reference research completed where required.
- [ ] Design direction established.
- [ ] Typography and color roles defined.
- [ ] Responsive strategy considered.
- [ ] Accessibility requirements identified.

### During implementation

- [ ] Reusable tokens and components used.
- [ ] Hierarchy and spacing are consistent.
- [ ] No generic template patterns without justification.
- [ ] Interactions have complete states.
- [ ] Content and functionality preserved as required.
- [ ] No unnecessary dependencies or effects.
- [ ] Responsive behavior developed alongside desktop.

### Before approval

- [ ] All required viewport sizes reviewed.
- [ ] Browser zoom reviewed where applicable.
- [ ] Keyboard and focus behavior tested.
- [ ] Contrast and text readability checked.
- [ ] Forms and errors reviewed.
- [ ] Loading, empty and error states reviewed.
- [ ] No overflow, clipping or overlap.
- [ ] Console and network checked.
- [ ] Performance measured where required.
- [ ] Screenshots captured for important states.
- [ ] Design issues resolved or explicitly documented.

---

## 19. Design change control

When the owner asks for a visual redesign:

- Confirm whether the request is visual-only or includes UX changes.
- Preserve content, routes, APIs and business logic unless change is explicitly requested.
- Inspect shared components before editing them.
- Identify other pages that use affected components.
- Avoid introducing inconsistent one-off styles.
- Update design tokens/components where appropriate.
- Compare before and after at relevant viewport sizes.
- Record major approved design decisions in the project documentation and Graphify.

Do not perform broad refactors as a side effect of a visual request.

---

## 20. Definition of done

A page or interface is ready only when:

- It supports the intended user task.
- Its visual direction is coherent and product-appropriate.
- Typography, spacing, color and components follow a consistent system.
- It does not look like an unmodified generic AI template.
- It works at the required viewport sizes and zoom levels.
- Interactive states are complete and understandable.
- Keyboard and accessibility requirements are met.
- Content and functionality match approved requirements.
- No critical console, layout or interaction defects remain.
- Performance and security requirements are checked under the applicable project standards.
- The owner can review the result against the agreed reference and acceptance criteria.

**Core principle:** Design the experience around the product, its users and their tasks. Do not decorate a generic layout and call it product design.
