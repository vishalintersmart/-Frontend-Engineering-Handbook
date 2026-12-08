# Universal SEO & Technical SEO Engineering Standard

**Document type:** Reusable SEO and discoverability standard  
**Applies to:** HTML websites, WordPress, React, Next.js, web applications and content-driven websites  
**Purpose:** Make websites technically accessible to search engines, understandable to users and structured for sustainable organic visibility.

---

## 1. SEO principles

SEO must support a useful, accessible and technically sound website. It is not a substitute for quality content or a good product.

- Build pages for users first.
- Make important content discoverable through crawlable links.
- Give every indexable page a clear purpose and search intent.
- Use accurate titles, descriptions, headings and URLs.
- Avoid duplicate, thin, misleading or automatically generated low-value pages.
- Preserve URL equity when pages move or are removed.
- Use structured data only when it accurately represents visible page content.
- Measure performance using real search and analytics data.
- Never promise rankings, traffic or indexing outcomes.
- Never claim a page is indexed based only on a successful deployment or sitemap submission.

SEO requirements should be considered during content planning, design, development, migration and release.

---

## 2. SEO discovery and planning

Before implementation, establish:

- Website purpose and target audience
- Main products/services/topics
- Geographic targeting, if relevant
- Primary conversion goals
- Existing domain and URL history
- Existing search performance and analytics access
- Competitors and search-result context
- Planned page inventory
- Content ownership and update process
- CMS and rendering technology
- Migration or redesign risks
- Legal, privacy and consent requirements

### Keyword and search intent research

For important pages, identify:

- Primary topic/query
- Related subtopics and questions
- Search intent (informational, navigational, commercial or transactional)
- Intended audience
- Desired user action
- Competing or overlapping pages
- Supporting content needed

Do not force keywords into copy unnaturally. Avoid creating multiple pages that target the same intent without a clear differentiation.

### Page mapping

Maintain a page/keyword map where useful:

| Page | Primary intent/topic | Supporting topics | Indexing decision | Canonical |
|---|---|---|---|---|
| Homepage | Brand and main offering | Core services | Index | Self |
| Service page | Specific service | Benefits, process, FAQs | Index | Self |
| Blog article | Informational topic | Related questions | Index | Self |
| Thank-you page | Conversion confirmation | None | Usually noindex | As appropriate |
| Private portal | Authenticated utility | None | Noindex and access-controlled | Not a public landing page |

This is illustrative. Decide indexing based on the actual purpose and content of each URL.

---

## 3. Information architecture and URL design

- Use a clear hierarchy that reflects the site's content and user journeys.
- Keep URLs descriptive, readable and stable.
- Use lowercase paths and a consistent separator convention.
- Avoid unnecessary parameters and session identifiers in indexable URLs.
- Avoid excessive folder depth without an information architecture reason.
- Use one preferred hostname and protocol.
- Define trailing-slash behavior consistently.
- Link related pages contextually.
- Ensure important pages are reachable through crawlable internal links.
- Avoid orphan pages unless they are intentionally excluded from navigation and indexing.

Do not change established URLs casually. A URL change requires redirect mapping and post-release verification.

---

## 4. Titles and meta descriptions

### Title tags

Each indexable page should have a unique, descriptive title that:

- Accurately reflects the page content
- Places the main topic naturally
- Identifies the brand where useful
- Avoids keyword stuffing
- Avoids repetitive boilerplate
- Is concise enough to communicate clearly in search results

Search engines may rewrite titles. A title tag does not guarantee the exact displayed snippet.

### Meta descriptions

- Write a unique, useful summary for important indexable pages.
- Reflect the actual page content.
- Explain the value or purpose of the page.
- Include a natural call to action where suitable.
- Avoid keyword lists and duplicate descriptions.
- Do not promise that a particular description will appear in search results.

### Metadata QA

- Check for missing titles/descriptions.
- Check duplicates.
- Check accidental template placeholders.
- Check special characters and encoding.
- Check metadata after CMS rendering and production deployment.

---

## 5. Heading structure and page content

- Use one clear primary page heading in the main content where appropriate.
- Maintain logical heading hierarchy.
- Do not choose heading levels merely for visual size.
- Keep headings descriptive and useful.
- Avoid repeating the same heading across unrelated pages.
- Ensure page content satisfies the page's intended search purpose.
- Provide original, accurate and useful information.
- Use clear language and meaningful section organization.
- Include relevant supporting detail rather than padding content to reach an arbitrary word count.
- Keep important content available in the rendered page, not only inside inaccessible interactions.
- Use meaningful link text rather than repeated “click here” labels.

Do not fabricate expertise, author credentials, customer outcomes, reviews, certifications or factual claims.

---

## 6. Canonical URLs and duplicate content

Use canonical tags to identify the preferred URL when duplicate or substantially similar accessible URLs exist.

- Use absolute canonical URLs.
- Ensure canonical targets are valid and indexable.
- Avoid canonical chains and loops.
- Ensure canonical targets return the intended status.
- Use self-referencing canonicals on preferred indexable pages where appropriate.
- Keep canonical tags consistent with internal links and sitemap URLs.
- Do not canonicalize unrelated pages to the homepage.
- Do not use canonical tags as a substitute for redirects when a URL has permanently moved.
- Review query parameters, pagination, print views and alternate URL variants.

Canonical tags are hints to search engines, not guaranteed directives.

---

## 7. Robots directives and crawl control

Understand the difference between:

- `robots.txt` — crawl access guidance
- `noindex` — indexing directive when the crawler can access and read the page
- Authentication/access control — actual restriction of private content

### Public production pages

- Allow crawling of intended public pages and assets.
- Avoid blocking CSS, JavaScript or images required to understand the page.
- Do not accidentally block important directories.
- Remove unintended `noindex` directives before production indexing.
- Verify the effective robots directives after deployment.

### Staging and beta

- Use authentication or another access-control mechanism for private previews.
- Apply `noindex` to pages that should not appear in search results.
- Configure staging robots rules as an additional safeguard.
- Do not rely on `robots.txt` alone to keep private content confidential.
- Ensure staging URLs do not leak through public links or sitemaps.
- Use separate staging and production configuration.

### Private applications and portals

- Protect private pages with authentication and authorization.
- Use `noindex` as an additional indexing safeguard.
- Do not expose private information merely because a route is disallowed in robots.txt.

---

## 8. XML sitemaps

- Generate XML sitemaps for canonical, indexable URLs.
- Include only URLs that should be indexed.
- Exclude redirects, errors, private pages and `noindex` pages.
- Use absolute URLs on the preferred hostname and protocol.
- Keep sitemap entries consistent with canonical tags.
- Use sitemap indexes when the site is large enough to require them.
- Keep sitemap files valid and within supported size/URL limits.
- Update sitemaps when content changes.
- Reference the sitemap in `robots.txt` where appropriate.
- Submit through the relevant search engine webmaster tools when access is available.

A sitemap helps discovery; it does not guarantee crawling, indexing or ranking.

---

## 9. Internal links and navigation

- Use real anchor links for navigation.
- Ensure important pages have relevant internal links.
- Use descriptive anchor text.
- Link related services, articles and resources naturally.
- Avoid broken internal links.
- Avoid excessive repeated footer links intended only to manipulate rankings.
- Keep navigation crawlable and keyboard accessible.
- Ensure mobile navigation exposes the same important destinations.
- Use breadcrumbs where they genuinely help orientation and site hierarchy.
- Avoid orphaned indexable pages.

Do not use JavaScript-only click handlers as the sole way to navigate to important pages when a normal link is appropriate.

---

## 10. Redirects and status codes

Use HTTP status codes deliberately.

- `200` — valid page
- `301` — permanent redirect
- `302` — temporary redirect where appropriate
- `404` — resource not found
- `410` — resource intentionally and permanently removed where appropriate
- `5xx` — server failure

### Redirect rules

- Map old URLs to the closest relevant replacement.
- Avoid redirecting every removed URL to the homepage.
- Avoid redirect chains and loops.
- Update internal links to point directly to final URLs.
- Update canonical tags and sitemaps.
- Preserve query parameters only when needed and safe.
- Verify redirects after deployment.
- Keep a redirect map for migrations.

A redirect should preserve user intent, not merely avoid a 404.

---

## 11. Structured data and schema markup

Use structured data only when it accurately describes the visible page and complies with the relevant search engine guidelines.

Potential schema types, depending on the actual content, include:

- Organization
- LocalBusiness
- WebSite
- WebPage
- BreadcrumbList
- Article
- Product
- Service where supported and appropriate
- Event
- JobPosting
- Course
- VideoObject
- FAQPage only where current eligibility and guidelines support its use

### Implementation rules

- Use the most specific accurate type.
- Ensure structured data matches visible page content.
- Do not invent ratings, reviews, prices, availability, dates or credentials.
- Do not mark up hidden or misleading content.
- Use valid identifiers and canonical URLs.
- Avoid duplicate conflicting schema from themes and plugins.
- Keep data updated when page content changes.
- Validate with appropriate structured-data testing tools.
- Review warnings and errors rather than assuming all warnings are fatal.

Structured data can make a page eligible for certain search features; it does not guarantee rich-result display.

---

## 12. Image and media SEO

- Use descriptive filenames where practical.
- Write meaningful alt text for informative images.
- Use empty alt text for decorative images.
- Avoid keyword stuffing in alt attributes.
- Use appropriate image dimensions and modern formats.
- Provide responsive image sources where useful.
- Set width/height or aspect ratio to reduce layout shift.
- Use descriptive captions when they add context.
- Ensure important text is not embedded only inside images.
- Add video metadata and captions where appropriate.
- Use VideoObject structured data only when accurate and suitable.
- Ensure media is crawlable and accessible where discovery is required.

Image optimization must also follow the project's performance standards.

---

## 13. Technical rendering and JavaScript SEO

Search engines may process JavaScript-rendered content differently from static HTML. Verify the actual rendered output.

### General requirements

- Important content should be present in crawlable HTML or reliably rendered.
- Use real links for navigation.
- Ensure titles, metadata, canonical and robots directives render correctly.
- Avoid requiring user interaction before critical page content exists.
- Do not hide important text behind inaccessible client-only states.
- Avoid rendering errors and hydration failures.
- Ensure critical resources are not blocked.
- Test representative pages using search engine URL inspection/rendering tools where available.

### React and Next.js

- Choose server rendering, static generation or client rendering based on page needs.
- Prefer server-rendered or statically generated content for important public landing/content pages where appropriate.
- Ensure metadata is generated correctly for each route.
- Avoid duplicate or stale metadata across dynamic routes.
- Generate canonical URLs from the correct production origin.
- Ensure dynamic routes return appropriate status codes.
- Handle not-found routes correctly.
- Avoid exposing private data in pre-rendered output or serialized props.
- Verify the rendered HTML and browser output.

Do not assume that using Next.js automatically makes a site SEO-ready.

---

## 14. WordPress SEO implementation

- Choose one primary SEO plugin or a clearly defined metadata implementation.
- Avoid duplicate metadata/schema output from multiple plugins or theme code.
- Configure titles and descriptions for relevant content types.
- Configure canonical URLs correctly.
- Review category, tag, author, date and archive indexing decisions.
- Prevent thin or duplicate archive pages from being indexed unnecessarily.
- Ensure XML sitemap behavior is correct.
- Review attachment/media page behavior.
- Ensure pagination and breadcrumbs are handled appropriately.
- Preserve URL slugs during content migration where possible.
- Use redirects when URLs change.
- Verify metadata on actual rendered frontend pages, not only in the admin editor.

Do not assume plugin defaults match the project's SEO strategy.

---

## 15. Local SEO

For businesses serving a geographic area, where relevant:

- Keep business name, address and phone information consistent.
- Use accurate business hours and service areas.
- Maintain an appropriate Google Business Profile.
- Add location information naturally to relevant pages.
- Create genuinely useful location pages only where there is distinct local content or service value.
- Use LocalBusiness schema only when accurate.
- Keep contact details and map links correct.
- Provide clear directions and service information.
- Do not create doorway pages that only swap city names.
- Do not fabricate reviews or business locations.

---

## 16. International and multilingual SEO

For multilingual or regional websites:

- Define the language and regional targeting strategy.
- Use correct language attributes.
- Use `hreflang` only for genuine alternate language/region versions.
- Ensure alternate URLs are reciprocal and valid.
- Use self-referencing canonicals on each preferred language version where appropriate.
- Avoid automatically redirecting users or crawlers in ways that prevent access to alternate versions.
- Translate content naturally; do not rely on unreviewed machine translation for important pages.
- Keep navigation and user language selection clear.
- Handle locale-specific dates, currencies and contact details accurately.

---

## 17. Accessibility and SEO alignment

Many accessibility practices also improve content understanding and usability.

- Use semantic HTML.
- Keep heading hierarchy logical.
- Use descriptive links.
- Provide image alternatives.
- Label forms.
- Make navigation keyboard accessible.
- Ensure important content is available without hover-only interactions.
- Use readable contrast and typography.
- Avoid content that depends solely on color or animation.
- Provide captions/transcripts for meaningful media where appropriate.

Do not treat accessibility as a keyword-ranking trick. It is a product quality requirement in its own right.

---

## 18. SEO performance and Core Web Vitals

Follow the Universal Web Security & Performance Engineering Standard.

Current “good” Core Web Vitals field thresholds at the 75th percentile:

| Metric | Good threshold |
|---|---:|
| LCP | ≤ 2.5 seconds |
| INP | ≤ 200 milliseconds |
| CLS | ≤ 0.1 |

Also review:

- Mobile PageSpeed/Lighthouse
- Desktop PageSpeed/Lighthouse
- FCP
- TTFB
- TBT in lab testing
- Image and font loading
- JavaScript execution
- Third-party scripts
- Layout shifts
- Server and CDN response

PageSpeed 100 may be a project target, but do not sacrifice essential functionality or accessibility to chase a score. Record actual scores and test conditions. Lab metrics and field data are not interchangeable.

---

## 19. Analytics and search monitoring

Where approved and configured:

- Verify analytics installation.
- Verify search engine webmaster verification.
- Track meaningful conversions and events.
- Respect consent and privacy requirements.
- Avoid collecting unnecessary personal information.
- Monitor indexing, coverage and crawl issues.
- Review queries, impressions, clicks and landing pages.
- Monitor Core Web Vitals field data where available.
- Review manual actions and security issues.
- Compare trends over suitable periods; avoid conclusions from tiny samples.

Do not claim analytics or Search Console is connected unless access and data have been verified.

---

## 20. Website migration and redesign SEO

A migration is a high-risk SEO event.

Before migration:

- Crawl and inventory existing URLs.
- Export important metadata and page content.
- Identify indexed, linked and high-traffic URLs where data is available.
- Map old URLs to new destinations.
- Identify pages to retain, merge, redirect or remove.
- Preserve useful content and internal links.
- Record current sitemap and robots behavior.
- Capture baseline search and analytics metrics where available.

During migration:

- Implement the approved redirect map.
- Preserve or intentionally improve content and metadata.
- Update canonical URLs.
- Generate the new sitemap.
- Verify robots and noindex settings.
- Update internal links.
- Ensure HTTPS and hostname consistency.
- Test representative page types.

After migration:

- Crawl the new site.
- Test redirects, status codes and canonicals.
- Submit the new sitemap where applicable.
- Inspect important URLs.
- Monitor crawl/indexing reports and traffic trends.
- Fix unexpected 404s, redirect chains and blocked resources.
- Keep redirects in place for an appropriate period; do not remove them immediately after launch.

Do not promise that rankings or traffic will remain unchanged after a migration.

---

## 21. Beta and production indexing release gate

### Staging/beta

- [ ] Staging access is protected where content is private.
- [ ] `noindex` is applied to pages that must not be indexed.
- [ ] Staging robots behavior is reviewed.
- [ ] Staging URLs are not included in production sitemaps.
- [ ] Staging canonical behavior is intentional.
- [ ] No sensitive content is exposed publicly.

### Production

- [ ] Production pages intended for indexing are not accidentally noindexed.
- [ ] Production robots.txt does not block important pages or assets.
- [ ] Canonical URLs use the correct production origin.
- [ ] XML sitemap contains only intended canonical URLs.
- [ ] Sitemap is reachable and valid.
- [ ] Important pages have unique titles and descriptions.
- [ ] Structured data is valid and accurate.
- [ ] Internal links point to final URLs.
- [ ] Redirects work and do not loop.
- [ ] HTTPS and preferred hostname are consistent.
- [ ] Search engine inspection tools are used where access is available.

Never remove staging protections without confirming the production environment and release scope.

---

## 22. SEO audit checklist

### Crawlability and indexing

- [ ] Robots.txt reviewed.
- [ ] Meta robots and X-Robots-Tag reviewed.
- [ ] Important pages crawlable.
- [ ] Private pages access-controlled.
- [ ] Sitemap valid and current.
- [ ] Canonical tags valid.
- [ ] No accidental staging URLs exposed.

### On-page SEO

- [ ] Unique page titles.
- [ ] Useful meta descriptions.
- [ ] Logical heading hierarchy.
- [ ] Content matches search intent.
- [ ] Images have appropriate alt text.
- [ ] Internal links are descriptive.
- [ ] No obvious duplicate/thin pages.

### Technical SEO

- [ ] Correct HTTP status codes.
- [ ] Redirect map verified.
- [ ] No redirect chains/loops of concern.
- [ ] HTTPS and hostname consistency.
- [ ] Mobile rendering reviewed.
- [ ] JavaScript-rendered content verified.
- [ ] Structured data validated.
- [ ] Broken links checked.

### Performance and accessibility

- [ ] Mobile and desktop performance measured.
- [ ] Core Web Vitals reviewed where data exists.
- [ ] Layout stability checked.
- [ ] Semantic structure reviewed.
- [ ] Keyboard and accessible navigation checked.
- [ ] Media optimized.

### Monitoring

- [ ] Analytics verified where configured.
- [ ] Webmaster verification checked where available.
- [ ] Important URLs inspected.
- [ ] Baseline and post-release metrics recorded.
- [ ] Known limitations documented.

---

## 23. SEO reporting

Every SEO audit or release report should include:

- Site/domain and environment
- Audit date
- Tools and test conditions
- Pages/URLs reviewed
- Findings grouped by severity or impact
- Evidence and affected URLs
- Recommended action
- Owner/status
- Retest result
- Limitations and unavailable data

Distinguish:

- Confirmed technical defect
- Search engine warning
- Content recommendation
- Potential opportunity
- Unverified assumption

Do not claim a page is indexed, ranking, receiving traffic or generating conversions without evidence from an appropriate source.

---

## 24. Claude Code execution instructions

When implementing or reviewing SEO:

1. Read root `CLAUDE.md` and applicable project, UI/UX, performance, security and QA standards.
2. Read project status and query Graphify for routes, templates, content types, metadata logic and deployment configuration.
3. Inspect the actual rendered pages and current SEO implementation.
4. Establish which URLs should be indexable and which must remain private or excluded.
5. Confirm the preferred production hostname and URL conventions.
6. Create or update the page/keyword map where appropriate.
7. Implement metadata, canonical, robots, sitemap, redirects and structured data according to approved requirements.
8. Verify the rendered HTML and actual HTTP responses.
9. Test staging and production configurations separately.
10. Record actual audit results and update project status/Graphify when verified.

### Required discipline

- Do not invent search performance data.
- Do not promise ranking positions.
- Do not add schema for content that does not exist.
- Do not remove noindex from staging without authorization.
- Do not block private content as a substitute for access control.
- Do not change established URLs without a redirect plan.
- Do not install multiple SEO plugins that duplicate metadata or schema.
- Do not claim indexing merely because a sitemap was submitted.

---

## 25. Definition of done

SEO implementation is complete when:

- Search intent and page purpose are understood.
- Important pages have appropriate content and metadata.
- Crawl and index directives match the approved strategy.
- Canonical URLs and sitemaps are correct.
- Internal links and redirects are verified.
- Structured data is accurate and validated where used.
- Rendering and mobile behavior are checked.
- Performance and accessibility requirements are reviewed.
- Staging protections and production indexing settings are correct.
- Findings and limitations are documented.
- The owner has approved any material content or URL strategy changes.

**Core principle:** Make the right pages discoverable, make their purpose clear, and verify the technical signals actually delivered to search engines.
