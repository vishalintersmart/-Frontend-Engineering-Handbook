# Universal Frontend Animation & Motion Engineering Standard

**Document type:** Reusable frontend motion, interaction and animation engineering standard  
**Applies to:** HTML websites, WordPress themes, React, Next.js and other browser-based website interfaces  
**Core technologies:** CSS animations, GSAP, ScrollTrigger, Lenis, Anime.js and other approved libraries  
**Purpose:** Create polished, purposeful and performant motion while preserving usability, accessibility, responsive behavior and the approved design.

---

## 1. Core motion principles

Animation must improve communication, hierarchy, feedback or storytelling. It must not exist only to make a website look busy.

Every animation should have a clear purpose:

- Guide attention to important content.
- Explain a state change or interaction.
- Establish visual hierarchy.
- Support navigation and spatial relationships.
- Reveal content in a controlled way.
- Add appropriate brand character.
- Provide useful interaction feedback.

### Non-negotiable rules

- Preserve the approved design and motion behavior when converting an existing HTML website.
- Do not add animations to every element by default.
- Do not delay access to important content unnecessarily.
- Do not use motion that blocks navigation or interaction.
- Respect reduced-motion preferences.
- Keep content usable if JavaScript or an animation library fails.
- Avoid scroll hijacking and excessive parallax.
- Avoid animation that causes layout shifts or horizontal overflow.
- Test motion on real mobile devices where practical.
- Prefer simple CSS transitions for simple state changes.
- Use a JavaScript animation library only when the interaction requires it.

**Quality target:** Motion should feel intentional, restrained, consistent and connected to the interface—not like a collection of unrelated effects.

---

## 2. Motion discovery and inventory

Before implementing or changing animation, inspect the existing website and identify:

- CSS transitions and keyframes.
- GSAP timelines and tweens.
- ScrollTrigger instances.
- Lenis or other smooth-scroll configuration.
- Anime.js usage.
- Swiper or carousel motion.
- Lottie, video or canvas animation.
- Hover, focus and active-state transitions.
- Page-load and page-transition effects.
- Scroll reveal and parallax effects.
- Sticky and pinned sections.
- Counters, progress indicators and animated charts.
- Menus, dialogs, accordions and other interaction motion.
- Mobile-specific motion behavior.

Create an animation inventory:

| Element/section | Trigger | Motion purpose | Technology | Mobile behavior | Reduced-motion behavior |
|---|---|---|---|---|---|
| Hero content | Page load | Establish hierarchy | CSS/GSAP | Simplified | Static |
| Section reveal | Scroll | Guide attention | ScrollTrigger | Simplified/disabled | Visible immediately |
| Navigation | Hover/focus | Interaction feedback | CSS | Touch-safe | Immediate state |
| Page transition | Navigation | Continuity | Existing system | Tested | No transition |

Do not replace an existing animation system before understanding how it is initialized, controlled and cleaned up.

---

## 3. Choose the right animation technology

Use the simplest suitable tool.

| Requirement | Preferred approach |
|---|---|
| Simple hover/focus transition | CSS transition |
| Simple loading or repeating effect | CSS keyframes |
| Complex coordinated timeline | GSAP |
| Scroll-based animation and pinning | GSAP ScrollTrigger |
| Smooth scrolling when genuinely needed | Lenis |
| Lightweight JavaScript-driven property animation | Anime.js |
| Carousel/slider behavior | Existing approved slider library |
| Complex vector illustration animation | SVG/CSS/approved vector tool |
| Product demonstration | Video or carefully optimized interactive media |

Do not introduce multiple animation libraries that solve the same problem without a clear technical reason.

Before adding a dependency:

- Check whether the project already includes an equivalent library.
- Check bundle size and runtime cost.
- Check compatibility with the framework and build system.
- Check maintenance and licensing.
- Check mobile and reduced-motion behavior.
- Confirm the library is actually needed.

---

## 4. Motion design system

Define a small, consistent motion language.

### Motion tokens

Create reusable tokens for:

- Fast interaction feedback
- Standard transitions
- Slower emphasis transitions
- Entrance and reveal timing
- Easing curves
- Stagger intervals
- Distance and scale ranges
- Modal and navigation transitions

Example starting values (adapt to the design):

```css
:root {
  --motion-fast: 160ms;
  --motion-standard: 280ms;
  --motion-slow: 480ms;

  --ease-standard: cubic-bezier(0.2, 0.7, 0.2, 1);
  --ease-emphasized: cubic-bezier(0.16, 1, 0.3, 1);
}
```

These are illustrative tokens, not universal values. Use a consistent timing and easing system rather than assigning arbitrary durations to each component.

### Motion consistency

- Similar components should behave similarly.
- Use consistent hover and focus feedback.
- Avoid mixing unrelated easing styles without purpose.
- Keep movement distances restrained.
- Avoid excessive bounce, elastic effects and overshoot.
- Make entrance and exit behavior feel related.
- Do not animate every property when only one property needs to change.

---

## 5. CSS animation and transition standards

Use CSS for straightforward interactions and decorative motion.

Preferred properties for smooth animation include:

- `transform`
- `opacity`

Animate layout-affecting properties such as `height`, `width`, `top`, `left`, margins and padding only when necessary and after checking performance.

Rules:

- Avoid animating expensive properties continuously.
- Avoid large blur and shadow animations on many elements.
- Avoid applying `will-change` globally.
- Add `will-change` only when profiling shows a benefit and remove it when no longer needed.
- Ensure transitions do not prevent immediate user feedback.
- Avoid transitions on every property with `transition: all`.
- Keep focus indicators visible.
- Do not use animation as the only way to communicate state.

Use CSS custom properties for reusable motion values.

---

## 6. GSAP engineering standards

Use GSAP for complex, coordinated motion that benefits from timelines and precise control.

### Implementation rules

- Use timelines to coordinate related animations.
- Keep animation code modular and scoped to the component or page.
- Use clear names for timelines and references.
- Avoid unnecessary global timelines.
- Avoid duplicate initialization.
- Avoid creating animations repeatedly on every render.
- Clean up animations and event listeners when components unmount.
- Avoid animating elements before their layout and assets are ready when this causes jumps.
- Keep critical content visible if the animation does not initialize.
- Test route changes and repeated component mounting.

### React / Next.js

- Initialize browser-only animation code in an appropriate client-side lifecycle.
- Avoid accessing `window` or `document` during server rendering.
- Scope selectors to the component.
- Use the library's supported context or cleanup mechanism where available.
- Revert or kill animations and ScrollTriggers during cleanup.
- Avoid broad selectors that animate unrelated components.
- Prevent duplicate timelines after navigation or hydration.

Do not assume that code working in a static HTML page will work unchanged during React rendering, hydration or route transitions.

---

## 7. ScrollTrigger standards

Use ScrollTrigger when animation is meaningfully connected to scroll position.

- Define clear trigger elements and start/end points.
- Avoid pinning content unless it improves the experience.
- Keep pinned sections usable on small screens.
- Avoid overlapping pin spacers and sticky elements.
- Refresh measurements after significant layout changes.
- Account for images, fonts and dynamic content that change page height.
- Kill obsolete triggers during component cleanup.
- Avoid excessive numbers of independent triggers.
- Ensure content remains visible if ScrollTrigger fails.
- Test forward and reverse scrolling.
- Test fast scrolling and direct page loads to anchored sections.

### Scroll-based content

- Do not hide essential content until a scroll event occurs.
- Avoid long sequences that make users wait for content.
- Ensure page content remains discoverable without motion.
- Avoid forcing users through a fixed narrative when they need to navigate freely.
- Do not use scroll-linked animation to simulate essential functionality.

---

## 8. Lenis smooth scrolling

Smooth scrolling is optional. Use it only when it supports the intended experience and does not interfere with browser behavior.

Before adding Lenis, evaluate:

- Whether native scrolling already meets the design.
- Accessibility and reduced-motion behavior.
- Anchor links and deep links.
- Keyboard scrolling.
- Touch and trackpad behavior.
- Browser history and route changes.
- ScrollTrigger synchronization.
- Fixed and sticky elements.
- Performance on lower-powered mobile devices.

### Integration rules

- Use the official integration approach for the installed version.
- Keep a single controlled instance.
- Avoid multiple competing scroll loops.
- Synchronize with ScrollTrigger using the documented integration.
- Clean up animation frames, listeners and instances.
- Ensure anchor navigation works.
- Ensure browser back/forward behavior remains correct.
- Disable or simplify smooth scrolling when reduced motion is requested.

Do not override native scrolling in a way that makes the page difficult to control.

---

## 9. Anime.js standards

Use Anime.js for focused JavaScript-driven animation when it is a better fit than CSS or the existing GSAP implementation.

- Confirm the installed Anime.js version and API.
- Avoid adding it solely for simple transitions.
- Keep animation definitions close to the component they control.
- Avoid duplicate instances.
- Stop or clean up animations when components are removed.
- Avoid competing animations targeting the same property.
- Keep motion responsive to viewport and user preferences.
- Profile complex sequences on mobile.

Do not mix Anime.js and GSAP on the same element unless ownership and sequencing are explicit.

---

## 10. Scroll reveal and entrance animation

Reveal effects should support content hierarchy, not hide the website.

- Keep initial content available if JavaScript is disabled.
- Avoid setting all page content to `opacity: 0` before scripts load.
- Use progressive enhancement.
- Keep stagger delays short and purposeful.
- Avoid animating long lists item-by-item when it delays scanning.
- Do not repeatedly replay an animation in a distracting way.
- Ensure users arriving at an anchor can see the target content.
- Ensure browser back/forward navigation does not leave content hidden.
- Avoid triggering reveal animations for every tiny element.

For critical hero text and primary actions, prioritize fast visibility and usability.

---

## 11. Parallax, pinned sections and immersive effects

Use immersive motion sparingly.

- Ensure parallax does not cause horizontal overflow.
- Keep movement subtle and tied to the design.
- Avoid large fixed backgrounds that perform poorly on mobile.
- Do not pin long sections that trap users in an experience.
- Provide a simpler mobile treatment where necessary.
- Avoid large continuously moving areas.
- Check content readability over moving backgrounds.
- Respect reduced motion.
- Keep touch scrolling natural.

A visually impressive desktop effect is not acceptable if it makes the mobile page difficult to use.

---

## 12. Interaction and micro-animation

Use motion to clarify state changes.

Examples:

- Button press feedback
- Navigation underline or active indicator
- Dropdown opening and closing
- Accordion expansion
- Tab selection
- Modal entry and exit
- Form success and error feedback
- Loading and progress states
- Copy-to-clipboard confirmation
- Carousel transitions

Requirements:

- The state must update correctly even if animation is interrupted.
- Do not delay important actions until an animation finishes.
- Ensure keyboard and screen-reader behavior is correct.
- Provide a non-animated state change when reduced motion is enabled.
- Avoid motion that implies an action succeeded when it did not.
- Avoid decorative movement on disabled controls.

---

## 13. Page transitions

Page transitions may be used when they improve continuity without harming navigation.

- Keep transitions brief.
- Do not block access to the destination page unnecessarily.
- Preserve browser history and deep linking.
- Ensure direct page loads work.
- Ensure refresh works.
- Handle failed navigation.
- Avoid leaving the viewport blank if scripts fail.
- Respect reduced motion.
- Verify analytics and page-view tracking still work.
- Ensure focus and document title update appropriately.

Do not use a page transition that hides a broken or slow destination behind an indefinite loading animation.

---

## 14. Responsive motion

Test motion at the project's actual responsive breakpoints.

- Reduce or remove expensive effects on mobile where needed.
- Avoid pinning layouts that cannot fit small viewports.
- Check text and image movement for clipping.
- Check touch interactions; hover is not a mobile interaction.
- Avoid scroll effects that compete with native touch scrolling.
- Check landscape and portrait behavior.
- Recalculate trigger positions after responsive layout changes.
- Verify orientation changes.
- Ensure the animation does not cause horizontal overflow.

Do not assume that a desktop animation will scale correctly just because the CSS layout is responsive.

---

## 15. Accessibility and reduced motion

Respect the user's motion preferences.

Use the `prefers-reduced-motion` media query and equivalent JavaScript preference checks where required.

Example CSS:

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    scroll-behavior: auto !important;
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

This example may need project-specific refinement. Do not apply a blanket override that breaks essential state transitions or component behavior.

Requirements:

- Provide a reduced-motion version of major animation sequences.
- Avoid large movement, parallax and scroll hijacking for reduced-motion users.
- Keep content visible without entrance animation.
- Ensure motion is not the only source of information.
- Provide pause, stop or hide controls for qualifying automatically moving content.
- Avoid flashing content.
- Preserve keyboard access and focus behavior.
- Test the reduced-motion setting in the operating system/browser.

Reduced motion should produce a complete, understandable website—not a broken or partially hidden one.

---

## 16. Performance and stability

Animation must not degrade the website.

Check:

- Frame stability during motion.
- Main-thread workload.
- Layout and paint activity.
- JavaScript bundle size.
- Number of active timelines and triggers.
- Mobile CPU and battery impact.
- Image/video decoding.
- Font loading and layout shifts.
- Memory leaks after route changes.
- Scroll responsiveness.

Rules:

- Prefer transform and opacity where appropriate.
- Avoid continuous animation when the element is not visible.
- Pause or reduce off-screen decorative motion where practical.
- Avoid animating large numbers of DOM nodes.
- Avoid repeated layout reads and writes in tight loops.
- Avoid expensive filters and large shadows on many elements.
- Use optimized media.
- Do not load animation libraries on pages that do not need them when code splitting is practical.
- Profile before and after performance-sensitive changes.

---

## 17. WordPress theme integration

When converting approved HTML animation into WordPress:

- Preserve existing motion behavior.
- Enqueue scripts and styles through WordPress APIs.
- Avoid duplicate library loading.
- Load dependencies in the correct order.
- Avoid hardcoded development paths.
- Ensure scripts work across WordPress templates.
- Reinitialize page-specific animation safely when navigation changes.
- Avoid relying on scripts that only work on the homepage.
- Keep ACF-managed content visible even if animation initialization fails.
- Ensure optional content removal does not leave broken triggers.
- Recalculate scroll positions when dynamic content changes page height.

Do not add a new animation library if the existing HTML project already has a suitable working implementation.

---

## 18. React and Next.js integration

- Separate animation logic into reusable hooks or component-level utilities where appropriate.
- Use client components only where browser-side animation requires them.
- Avoid server-side access to browser globals.
- Initialize after the relevant DOM is available.
- Clean up timelines, triggers, listeners and animation frames.
- Avoid stale element references after route changes.
- Handle conditional rendering and dynamic content.
- Avoid hydration mismatches.
- Ensure animations do not run twice in development due to lifecycle behavior.
- Test production builds, not only development mode.

Do not use global selectors that unintentionally animate elements across multiple component instances.

---

## 19. Animation testing checklist

### Visual behavior

- [ ] Motion matches the approved design.
- [ ] Timing and easing are consistent.
- [ ] No unexpected flicker or flash.
- [ ] No layout shift or content jump.
- [ ] No overlap or clipping.
- [ ] No horizontal overflow.
- [ ] No content remains hidden.

### Interaction

- [ ] Hover and focus states work.
- [ ] Touch interaction works.
- [ ] Menus and dialogs remain operable.
- [ ] Interrupted animations leave correct state.
- [ ] Repeated interactions do not create duplicate animations.
- [ ] Route changes do not leave stale effects.

### Responsive and accessibility

- [ ] Desktop motion tested.
- [ ] Tablet motion tested.
- [ ] Mobile motion tested.
- [ ] Keyboard navigation works.
- [ ] Focus remains visible.
- [ ] Reduced-motion mode tested.
- [ ] Essential content remains available without animation.

### Performance

- [ ] No excessive main-thread work.
- [ ] No runaway animation loops.
- [ ] No duplicate ScrollTriggers.
- [ ] Cleanup verified.
- [ ] Mobile performance acceptable.
- [ ] No significant Core Web Vitals regression.

---

## 20. Claude Code implementation instructions

When asked to create, preserve, repair or optimize website animation:

1. Read the project's `CLAUDE.md` and applicable UI/UX, frontend, accessibility, QA and performance standards.
2. Query Graphify for the existing animation architecture, libraries, page behavior and known issues.
3. Inspect the current source before adding or replacing animation.
4. Identify the exact elements, trigger conditions and intended motion.
5. Reuse the existing animation library where appropriate.
6. Prefer CSS for simple transitions.
7. Do not add dependencies without a clear need.
8. Keep animations modular and clean up instances/listeners.
9. Preserve content visibility if JavaScript fails.
10. Implement reduced-motion behavior.
11. Test desktop, tablet and mobile.
12. Test route changes, repeated interactions and dynamic content.
13. Profile performance when motion is complex or causes regressions.
14. Report what was tested and any remaining limitations.
15. Update project status and Graphify with verified decisions.

### Stop and clarify before

- Replacing the approved animation style or motion system
- Adding a major animation dependency with licensing or bundle implications
- Introducing scroll hijacking or long pinned sequences
- Changing core navigation behavior
- Removing an existing interaction
- Making motion that may prevent access to essential content

Do not invent library APIs or claim an animation has been tested when it has not.

---

## 21. Definition of done

Motion work is complete when:

- Every animation has a clear purpose.
- The approved visual design and intended interaction are preserved.
- The correct technology is used for the complexity involved.
- No duplicate or conflicting animation systems exist.
- Components clean up timelines and listeners correctly.
- Content remains usable without JavaScript-driven animation.
- Reduced-motion preferences are respected.
- Keyboard, touch and responsive behavior work.
- No unacceptable performance or layout stability regression exists.
- Tests and known limitations are documented.
- Project status and Graphify reflect verified implementation details.

**Core principle:** Motion should make the website clearer, more engaging and more refined—never slower, less accessible or harder to control.
