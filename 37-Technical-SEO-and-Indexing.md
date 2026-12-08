# 37 – Technical SEO and Indexing

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every public website, all stacks.
>
> **Related Chapters:** 15 Performance (owns `noindex` and the Lighthouse target), 32 §10 (staging checks), 33 §10, 39 (go-live). Deep reference: `standards/UNIVERSAL_SEO_TECHNICAL_SEO_STANDARD.md`.

Never invent search data, promise rankings, or claim a page is indexed, ranking or converting without evidence from an appropriate source. A submitted sitemap does not mean indexed.

---

# 1. Robots, noindex and access control

Three different things:

- `robots.txt`: crawl guidance only.
- `noindex` / `X-Robots-Tag`: indexing directive, effective only if the page can be crawled and read.
- Authentication: the actual restriction of private content.

Do not use `robots.txt` to protect private content.

**Staging / beta:** protect private previews with authentication, apply `noindex`, set staging `robots.txt` as an extra safeguard, keep staging URLs out of production sitemaps and public links, use separate staging and production configuration.

**This handbook's rule:** every build stays `noindex, nofollow` until the user announces go-live (Chapter 15). Never remove staging protection without confirming the production environment and release scope.

**Production (after go-live):** allow crawling of intended pages and assets. Do not block CSS, JS or images needed to render. Remove unintended `noindex`. Verify the effective directives on the live response.

# 2. Titles, descriptions, headings

- Unique `<title>` and meta description per important page, matching search intent. Logical heading hierarchy, one `h1`, content matches the page's purpose.
- Descriptive internal links with real anchors. No JS-only navigation to important pages. No orphan indexable pages. Breadcrumbs only where they genuinely help.

# 3. Canonical URLs and hostnames

- Self-referencing canonical on indexable pages, using the correct production origin. Never a staging or `.local` origin.
- One preferred hostname and protocol: `www` / non-`www` consistent, HTTP redirects to HTTPS, no redirect loops, no mixed content. URLs are case-consistent.
- Control duplicate URLs (parameters, trailing slashes, pagination, filters).

# 4. XML sitemap

Include only canonical, indexable URLs on the preferred host and protocol. Exclude redirects, errors, private and `noindex` pages. Keep entries consistent with canonical tags. Reference it from `robots.txt`. Keep it valid and current. Submit it in search-engine tools when access exists.

# 5. Redirects and status codes

`200` valid, `301` permanent, `302` temporary, `404` not found, `410` intentionally gone, `5xx` server failure.

- Map each old URL to the closest relevant new page. Not every removed URL goes to the homepage.
- No chains or loops. Update internal links, canonicals and sitemap to final URLs. Keep a redirect map for migrations. Verify after deployment.
- Do not change established URLs without a redirect plan.

# 6. Structured data

Use only when it accurately describes visible content and follows the search engine's guidelines. Most specific accurate type (Organization, LocalBusiness, WebSite, BreadcrumbList, Article, Product, Event, VideoObject; FAQPage only where currently eligible). Never invent ratings, reviews, prices, availability, dates or credentials. No duplicate or conflicting schema from theme plus plugin. Validate with a structured-data testing tool.

# 7. Images and media

Descriptive filenames, meaningful `alt` on informative images, `alt=""` on decorative, no keyword stuffing, modern formats, correct dimensions or aspect ratio, important text not baked into images, video metadata and captions where relevant.

# 8. Rendering and JavaScript SEO

Important content and links are in the rendered HTML (server-rendered or reliably rendered). Check the rendered output, not only the source. In Next.js, set per-route metadata (Chapter 29 Production Gates).

# 9. WordPress SEO

One SEO plugin (for example Yoast), never two that duplicate metadata or schema. Search-engine visibility setting follows the go-live rule. Check the plugin's sitemap, canonicals and schema output, not just the settings screen.

# 10. Migrations and redesigns

Crawl the old site first. Build the redirect map. Preserve URLs where possible, titles and descriptions where they performed. Verify redirects, canonicals and sitemap after launch. Record a baseline and post-release metrics.

# 11. Release gate: beta and production

**Staging**
- [ ] Private content access-protected.
- [ ] `noindex` applied. Staging robots reviewed.
- [ ] Staging URLs absent from production sitemaps and canonicals.
- [ ] No sensitive content public.

**Production (at go-live only)**
- [ ] Intended pages not noindexed. `robots.txt` does not block pages or assets.
- [ ] Canonicals use the production origin. Sitemap valid, reachable, canonical URLs only.
- [ ] Unique titles and descriptions on important pages.
- [ ] Structured data valid and accurate.
- [ ] Internal links point to final URLs. Redirects work, no loops.
- [ ] HTTPS and hostname consistent.
- [ ] Search-engine inspection used where access exists.

# 12. SEO audit checklist

- **Crawl and index:** robots.txt, meta robots and `X-Robots-Tag`, crawlable important pages, access-controlled private pages, valid sitemap, valid canonicals, no leaked staging URLs.
- **On page:** unique titles, useful descriptions, logical headings, alt text, descriptive links, no thin or duplicate pages.
- **Technical:** correct status codes, redirect map verified, HTTPS and hostname consistent, mobile rendering, JS-rendered content checked, structured data validated, broken links checked.
- **Performance and accessibility:** mobile and desktop measured, Core Web Vitals where data exists, layout stable, semantic structure, keyboard navigation, media optimized.
- **Monitoring:** analytics verified, webmaster verification checked, key URLs inspected, baseline and post-release metrics recorded, limitations documented.

# 13. Reporting

Every audit report: domain and environment, date, tools and test conditions, URLs reviewed, findings by severity with evidence and affected URLs, recommended action, owner and status, retest result, limitations. Label each finding as one of: confirmed technical defect, search-engine warning, content recommendation, potential opportunity, unverified assumption.

# Definition of done

Search intent and page purpose understood. Crawl and index directives match the approved strategy. Canonicals and sitemap correct. Internal links and redirects verified. Structured data accurate. Staging protected until go-live, then production verified not blocked. Results recorded honestly.
