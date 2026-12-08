# Universal Website Maintenance, Monitoring & Incident Response Standard

**Document type:** Reusable website operations and maintenance standard  
**Applies to:** HTML websites, WordPress, React, Next.js, PHP/Laravel website backends, databases, hosting and third-party website services  
**Purpose:** Keep websites secure, available, current and recoverable after launch through structured maintenance, monitoring, incident handling and documented ownership.

---

## 1. Scope and operating principles

A website is not complete when it is launched. It requires ongoing maintenance and operational ownership.

This standard covers:

- Website uptime and availability
- Hosting and server health
- WordPress core, theme and plugin maintenance
- Frontend and backend runtime maintenance
- Dependency and security updates
- Forms, email and third-party integrations
- Domain, DNS and SSL certificate monitoring
- Backups and restoration testing
- Performance and Core Web Vitals
- SEO and indexing health
- Error monitoring and incident response
- Client reporting and maintenance records

Operating principles:

- Monitor the website's critical user journeys, not only whether the homepage responds.
- Apply updates through a controlled process.
- Back up before risky maintenance.
- Test updates on staging when practical.
- Keep production access restricted.
- Record incidents, changes and recovery actions.
- Verify the actual live website after every maintenance activity.
- Never report an issue as resolved until the relevant behavior has been retested.

---

## 2. Website ownership and maintenance scope

Before maintenance begins, document:

- Website name and primary domain
- Business/client owner
- Technical owner
- Hosting provider and plan
- Domain registrar and DNS provider
- SSL certificate provider and renewal method
- Technology stack and runtime versions
- Repository and deployment method
- WordPress admin and maintenance ownership, if applicable
- Database and storage dependencies
- Third-party services and account owners
- Backup provider, location and retention
- Monitoring and alert destinations
- Support hours and escalation contacts
- Maintenance scope and exclusions

Do not place passwords, tokens, private keys or other secrets in the maintenance document. Record only the secure location or approved access method.

### Maintenance responsibility

Clarify who is responsible for:

- Routine updates
- Security patching
- Backups
- Restore tests
- Uptime and error monitoring
- Content changes
- SEO monitoring
- Incident response
- Hosting and domain renewals
- Client communication
- Approval of paid services or infrastructure changes

Do not assume hosting support includes application maintenance, or that a website developer owns the client's domain and third-party accounts.

---

## 3. Maintenance schedule

Use the schedule below as a baseline. Adjust frequency based on business criticality, update volume, traffic, risk and the hosting platform.

| Frequency | Maintenance activity |
|---|---|
| Daily or automated | Uptime checks, critical error alerts, backup job status |
| Weekly | Review security alerts, forms, email delivery, failed jobs and important site journeys |
| Monthly | Review core/plugin/dependency updates, backups, SSL/domain status, performance and broken links |
| Quarterly | Restore test, access review, dependency audit, SEO/indexing review and maintenance scope review |
| Before major release | Full backup, staging test, release checklist and rollback readiness |
| After every change | Smoke test, log review and maintenance record update |

For high-traffic or business-critical websites, use more frequent monitoring and a defined on-call/escalation process.

---

## 4. Uptime and availability monitoring

Monitor important public routes and services.

At minimum, consider:

- Homepage
- Main landing pages
- Contact or enquiry page
- Critical product/service pages
- Login or booking route, if applicable
- Important API health endpoint, if available

Monitoring should check more than an HTTP 200 response where practical.

Verify:

- Expected response status
- Expected page content or health marker
- Redirect behavior
- Response time
- TLS certificate validity
- Critical API dependencies
- Repeated failures from more than one check location where supported

### Alert design

- Define warning and critical thresholds.
- Avoid excessive alerts for brief, harmless failures.
- Send alerts to an actively monitored destination.
- Include the affected URL, time, environment and observed failure.
- Do not include secrets or unnecessary personal data in alerts.
- Test the alert route periodically.

A single successful homepage response does not prove the full website is operational.

---

## 5. Application and server monitoring

Review relevant signals based on the hosting environment:

- HTTP 4xx and 5xx rates
- PHP, Node.js or application runtime errors
- Database connection failures
- Slow requests and timeouts
- CPU, memory and storage utilization
- Disk capacity and inode usage where relevant
- Failed scheduled tasks
- Queue backlog, if used
- API provider failures
- SSL and DNS issues
- Deployment failures

### Logging standards

- Use structured, useful log messages.
- Include timestamps and request or correlation identifiers where available.
- Record enough context to investigate failures.
- Redact credentials, session tokens, payment data and sensitive personal information.
- Restrict log access.
- Define log retention and rotation.
- Avoid exposing debug logs publicly.
- Disable verbose debug output in production unless temporarily authorized and protected.

Do not enable public debug mode to investigate a live issue.

---

## 6. WordPress maintenance

### Update review

Review updates for:

- WordPress core
- Active theme
- Custom theme
- Plugins
- PHP version compatibility
- Database compatibility where relevant

Before applying updates:

1. Review the update notes and known compatibility risks.
2. Check the site's current version and customizations.
3. Confirm a recent backup.
4. Test on staging where practical.
5. Apply updates in a controlled order.
6. Verify frontend and admin behavior.
7. Check forms, email, navigation, search, media and important plugins.
8. Record the versions and outcome.

### WordPress-specific checks

- Confirm administrator accounts are expected and current.
- Review plugin inventory and remove unused components safely.
- Check scheduled events and failed cron tasks.
- Check database and cache health where tools permit.
- Verify media uploads and permissions.
- Review security alerts and suspicious files.
- Confirm XML-RPC and REST API exposure is intentional.
- Check login and password-reset workflows.
- Confirm backups are not publicly accessible.
- Verify the site is not unexpectedly in maintenance mode.

Do not update every plugin blindly on a live production site. Test and prioritize according to security and compatibility risk.

---

## 7. React, Next.js and dependency maintenance

- Review framework and runtime security advisories.
- Check outdated and vulnerable dependencies.
- Update packages deliberately.
- Use lockfiles and reproducible installs.
- Review breaking changes before major version upgrades.
- Run lint, type checks, tests and production builds.
- Test server-side rendering and client-side navigation.
- Check API routes, middleware and authentication.
- Review environment variable changes.
- Verify caching, ISR and revalidation behavior where used.
- Monitor serverless/function errors and execution limits.
- Remove unused packages only after confirming they are not required.

Do not run broad dependency upgrades on production without a tested build and release plan.

---

## 8. Domain, DNS and SSL monitoring

Maintain a record of:

- Domain registrar
- Domain expiration date
- Auto-renewal status
- DNS provider
- Nameservers
- Important DNS records
- SSL certificate issuer and expiry
- Certificate renewal method
- CDN or proxy configuration

Monitor:

- Domain renewal status
- Certificate expiry and renewal failures
- DNS resolution
- HTTP-to-HTTPS redirects
- Preferred hostname redirects
- Mixed content
- Unexpected DNS changes

Do not alter MX, SPF, DKIM or DMARC records during routine website maintenance without authorization. These records can affect business email.

Escalate domain or certificate expiry risks early enough to allow renewal and propagation.

---

## 9. Backup and restore maintenance

A backup process must be monitored and periodically tested.

### Backup scope

Depending on the site, include:

- Database
- User-uploaded media
- Application source and configuration
- WordPress content and custom code
- Required environment configuration through an approved secure process
- Object storage and other persistent data

### Backup checks

- Confirm the job completed successfully.
- Confirm the backup file or snapshot exists.
- Check size and integrity where possible.
- Confirm retention policy.
- Confirm storage is private and access-controlled.
- Ensure backups are separate from the production failure domain where practical.
- Monitor available backup storage.
- Record failures and remediation.

### Restore tests

Periodically restore to an isolated environment and verify:

- Database imports successfully.
- Files and media are present.
- Application starts.
- Configuration can be restored securely.
- Critical routes and workflows function.
- No restored environment accidentally sends live email, processes live payments or indexes as production.

Do not overwrite production to test a backup. Use an isolated restore target.

---

## 10. Security maintenance

Review the website's security posture regularly.

- Apply security patches in a controlled timeframe.
- Remove unused plugins, themes, packages and accounts.
- Review administrator and hosting access.
- Check MFA availability and enforcement.
- Review suspicious login activity.
- Review file permissions and public directories.
- Confirm security headers remain configured.
- Check HTTPS and cookie settings.
- Review exposed files, backups and debug endpoints.
- Monitor dependency and plugin advisories.
- Check for unexpected redirects, injected scripts and modified files.
- Review API keys and integration credentials for age and scope.
- Rotate credentials when required.
- Confirm staging and test systems do not expose production data.

If compromise is suspected, follow the incident process. Do not simply delete suspicious files without preserving evidence and understanding the source.

---

## 11. Form, email and integration maintenance

Regularly verify critical website integrations:

- Contact and enquiry forms
- SMTP and transactional email
- CAPTCHA or anti-spam verification
- Payment flows, if present
- Maps and embedded services
- Analytics and Tag Manager
- Newsletter or CRM integrations
- Webhooks and API connections
- Search and filtering features

Check:

- Credentials remain valid.
- Provider quotas and account status are healthy.
- Forms deliver to the intended recipients.
- Error handling is working.
- No duplicate integrations are active.
- Provider-side changes have not broken the website.
- Consent and privacy behavior remain appropriate.

Use approved test submissions. Do not send unsolicited marketing messages or live payments during routine testing.

---

## 12. Performance maintenance

Monitor performance over time rather than relying on a single launch-day score.

Review:

- Largest Contentful Paint (LCP)
- Interaction to Next Paint (INP)
- Cumulative Layout Shift (CLS)
- Time to First Byte (TTFB)
- Page weight and transfer size
- Image and font loading
- JavaScript execution and long tasks
- Cache hit behavior
- Database and API latency
- Mobile performance

### Maintenance actions

- Optimize newly added images and media.
- Remove unused scripts and styles where safe.
- Review third-party scripts.
- Check caching and CDN configuration.
- Review font loading and layout shifts.
- Check database growth and slow queries where relevant.
- Review Core Web Vitals field data when sufficient data exists.
- Re-test representative pages after major content or plugin changes.

Do not optimize only for a synthetic score while breaking real user workflows or visual quality.

---

## 13. SEO and content health

Review:

- Search Console coverage and indexing issues
- Sitemap availability and correctness
- Robots directives
- Canonical URLs
- Redirect chains and broken redirects
- 404 and 5xx pages
- Broken internal and external links
- Metadata and heading regressions
- Structured data validity
- Image alt text for meaningful content
- Page speed and mobile usability
- Unexpected noindex or staging directives

Content changes should preserve the intended URL and internal-link structure unless a migration is planned.

Do not remove or change important URLs without an approved redirect and SEO impact plan.

---

## 14. Content and media maintenance

- Review outdated business details, contact information and service content.
- Check important calls to action.
- Remove obsolete content only with owner approval.
- Verify uploaded images and documents.
- Check for broken media references.
- Optimize large new uploads.
- Confirm image alternatives and captions where appropriate.
- Check document links and download permissions.
- Ensure client editors can maintain content safely.

Do not replace client-managed content or media as part of technical maintenance without authorization.

---

## 15. Incident classification

Use a consistent severity model.

| Severity | Example | Response |
|---|---|---|
| Critical | Site unavailable, confirmed compromise, payment/security failure affecting users | Immediate escalation and incident response |
| High | Critical workflow broken, widespread 5xx errors, major data or email failure | Prioritized investigation and mitigation |
| Medium | Important page or integration degraded with workaround available | Scheduled urgent fix |
| Low | Minor visual defect, non-critical broken link or isolated content issue | Normal maintenance queue |

Severity should reflect business impact, affected users, data risk and available workarounds—not merely how difficult the bug is to fix.

Define response and update targets in the maintenance agreement. Do not promise service levels that the team or hosting provider cannot meet.

---

## 16. Incident response workflow

When an incident occurs:

1. **Detect:** Capture the alert, report or observed failure.
2. **Triage:** Confirm the affected environment, scope and user impact.
3. **Classify:** Assign severity and an incident owner.
4. **Contain:** Reduce further impact without destroying evidence.
5. **Investigate:** Review recent releases, configuration changes, logs and dependencies.
6. **Mitigate:** Restore service through an approved rollback, disablement or safe workaround.
7. **Verify:** Test the affected user journeys and system health.
8. **Communicate:** Provide accurate status updates to the owner and stakeholders.
9. **Recover:** Complete the permanent fix and confirm stable operation.
10. **Review:** Document root cause, timeline, impact and preventive actions.

Do not conceal incidents or report recovery before verification.

---

## 17. Security incident handling

If compromise, credential exposure or suspicious access is suspected:

- Restrict affected access where authorized.
- Preserve relevant logs and evidence.
- Avoid deleting evidence before investigation.
- Revoke or rotate exposed credentials.
- Review administrator, hosting and repository access.
- Identify affected systems and data.
- Check for persistence mechanisms, injected code and unauthorized accounts.
- Restore from a known-good backup only after assessing the compromise.
- Patch the root cause before returning to normal operation.
- Notify the responsible owner and follow applicable legal/contractual processes.
- Document findings and recovery actions.

Do not assume that restoring files alone removes an attacker or closes the original vulnerability.

---

## 18. Rollback and recovery

Before rollback:

- Identify the last known-good release.
- Confirm what changed.
- Check database migration compatibility.
- Check uploads and persistent files created after the backup.
- Confirm environment configuration.
- Identify whether DNS or CDN changes are involved.
- Obtain required approval.

After rollback:

- Verify critical routes and workflows.
- Check database connectivity.
- Test forms and integrations.
- Review logs and monitoring.
- Confirm the incident is contained.
- Record the deployed version and recovery result.

If database changes are not safely reversible, plan a compatible forward fix or controlled restoration. Do not blindly restore an old database and discard new user data.

---

## 19. Maintenance change management

For each significant maintenance change, record:

- Date and time
- Website and environment
- Request or reason
- Scope of change
- Risk and expected impact
- Backup reference
- Approval
- Implementer
- Tests performed
- Deployment/release identifier
- Result
- Rollback or recovery reference

For routine low-risk updates, use an appropriately lightweight record. For high-risk changes, use a formal change plan and approval.

Avoid making unrelated improvements during an incident fix or urgent maintenance release.

---

## 20. Client maintenance report

A periodic report should be factual and concise.

Suggested sections:

1. Reporting period
2. Website and environment
3. Uptime/availability summary, if monitored
4. Updates applied
5. Backup status
6. Security findings and remediation
7. Performance observations
8. SEO/indexing observations
9. Forms and integration test results
10. Incidents and resolution status
11. Outstanding risks and recommendations
12. Work planned for the next period

Clearly distinguish completed work, observations, recommendations and items requiring client approval.

Do not invent uptime percentages, backup success, test results or performance improvements.

---

## 21. Website maintenance checklist

### Availability and hosting

- [ ] Critical URLs checked.
- [ ] Uptime alerts reviewed.
- [ ] Hosting resource usage reviewed where available.
- [ ] Runtime and server errors reviewed.
- [ ] Domain renewal status checked.
- [ ] DNS and SSL status checked.

### Application and security

- [ ] WordPress/framework updates reviewed.
- [ ] Dependency and plugin security advisories reviewed.
- [ ] Unused components and accounts reviewed.
- [ ] Access and permissions reviewed.
- [ ] Security headers and HTTPS checked.
- [ ] Public debug, backup and repository files checked.

### Backups

- [ ] Backup job status verified.
- [ ] Backup retention and storage checked.
- [ ] Backup access remains restricted.
- [ ] Restore test completed according to schedule.

### Website functionality

- [ ] Main navigation and critical pages checked.
- [ ] Contact/enquiry forms tested.
- [ ] SMTP delivery verified.
- [ ] CAPTCHA or anti-spam flow verified.
- [ ] Important third-party integrations checked.
- [ ] Mobile and responsive behavior checked.

### Performance and SEO

- [ ] Core Web Vitals/performance reviewed.
- [ ] Large images and media reviewed.
- [ ] Broken links and error pages reviewed.
- [ ] Sitemap, robots and canonical behavior checked.
- [ ] Search Console issues reviewed where access exists.

### Reporting

- [ ] Maintenance changes recorded.
- [ ] Incidents documented.
- [ ] Outstanding risks communicated.
- [ ] Project status and Graphify updated with verified facts.

---

## 22. Claude Code maintenance instructions

When asked to maintain, monitor, audit or repair a website:

1. Read the project's `CLAUDE.md` and applicable development, QA, security, deployment and accessibility standards.
2. Query Graphify for the current architecture, hosting, release history, integrations and known incidents.
3. Inspect the current repository state and environment before making changes.
4. Confirm whether the target is local, development, staging or production.
5. Identify the actual monitoring, hosting and backup tools available; do not invent integrations or commands.
6. Review logs and provider dashboards only through authorized access.
7. Protect secrets and personal data during investigation.
8. Back up before risky changes and confirm the backup result.
9. Request approval before destructive, production-impacting or access-changing operations.
10. Make the smallest safe change that addresses the issue.
11. Run relevant regression, security and smoke tests.
12. Verify the live behavior when authorized and possible.
13. Record actual findings, actions, test results and remaining limitations.
14. Update project status and Graphify with verified facts.

### Mandatory stop conditions

Stop and obtain approval before:

- Deleting or overwriting production files or databases
- Restoring a production backup
- Changing DNS, registrar, SSL or email DNS records
- Disabling security controls or monitoring
- Rotating production credentials or changing account ownership
- Removing plugins, integrations or content that may be in active use
- Running destructive cleanup or database commands
- Taking actions that incur new hosting or provider charges

Never claim that a website is monitored, backed up, secure, restored or healthy unless the relevant evidence has been checked.

---

## 23. Definition of done

A maintenance or incident task is complete when:

- The target website and environment are confirmed.
- The issue or maintenance scope is understood.
- Changes are authorized and recorded.
- Backups and recovery requirements are addressed.
- The implementation or maintenance action is complete.
- Critical user journeys have been retested.
- Logs and monitoring show no unresolved critical failure.
- Remaining risks and limitations are documented.
- The owner receives an accurate summary.
- Project status and Graphify reflect verified facts.

**Core principle:** A well-maintained website is not merely online. It is monitored, secure, recoverable, current and continuously verified against the needs of its users.
