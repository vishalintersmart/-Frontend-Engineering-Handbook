# Universal Website Integrations & Automation Engineering Standard

**Document type:** Reusable website integration and automation standard  
**Applies to:** HTML websites, WordPress, React, Next.js, PHP/Laravel website backends and approved third-party services  
**Purpose:** Integrate external services into websites securely, reliably and maintainably, with clear failure handling and end-to-end verification.

---

## 1. Scope

Use this standard for website-related integrations such as:

- SMTP and transactional email
- Contact, enquiry, booking and lead forms
- Google reCAPTCHA and other bot-protection services
- Google Maps and map embeds
- Google Analytics, Google Tag Manager and consent-aware analytics
- Search Console and website verification
- Payment gateways and checkout services
- Newsletter and email marketing platforms
- CRM and lead-management platforms
- Social media embeds and sharing
- External REST/GraphQL APIs
- Webhooks and callback endpoints
- Scheduled website tasks and synchronization jobs
- WordPress plugins, hooks and external service connectors

This standard is for website projects. Do not import requirements from unrelated internal business applications or HR systems unless the current website project explicitly requires them.

---

## 2. Integration discovery and planning

Before implementation, establish:

- The business purpose of the integration
- The exact user journey it supports
- The provider and account owner
- Required API features and plan limitations
- Data sent to and received from the provider
- Authentication method
- Required credentials and configuration variables
- Privacy, consent and retention implications
- Rate limits, quotas and pricing implications
- Failure behavior and fallback experience
- Testing and production verification method
- Who owns the provider account and ongoing maintenance

Do not add an integration merely because it is common on other websites. Confirm that it serves a real requirement.

### Integration register

Maintain a simple project record:

| Integration | Purpose | Environment | Owner | Verification |
|---|---|---|---|---|
| SMTP provider | Website email delivery | Staging/Production | Client/project owner | Test message received |
| reCAPTCHA | Form abuse prevention | Staging/Production | Client/project owner | Valid and invalid token tests |
| Analytics | Traffic measurement | Production | Client/project owner | Test event/debug view |
| Maps | Location display | As required | Client/project owner | Correct location and load |

Record provider references and configuration variable names, never secret values.

---

## 3. General integration architecture

- Keep provider-specific code isolated behind a reusable service or adapter where practical.
- Keep API calls out of presentation components when a backend service is appropriate.
- Use server-side integration for private credentials and privileged operations.
- Keep public browser configuration limited to values designed to be public.
- Validate and normalize input before sending data to external providers.
- Validate provider responses before trusting or displaying them.
- Apply timeouts and controlled error handling.
- Avoid coupling unrelated website features to one provider.
- Document dependencies, setup and fallback behavior.
- Prefer official SDKs and documented APIs.
- Pin and review package/plugin versions.

Do not expose private API credentials in HTML, client-side JavaScript, browser storage, public source maps or network responses.

---

## 4. Environment and credential management

Use separate configuration for local development, staging and production.

### Configuration rules

- Keep real secrets in a secure secret manager, hosting environment settings or approved CI/CD variables.
- Keep local `.env` files out of Git.
- Provide `.env.example` with variable names and placeholder values only.
- Never store real passwords, API keys, SMTP app passwords, payment secrets or webhook signing secrets in Markdown or Graphify.
- Use different test and live credentials.
- Restrict credentials to the minimum required permissions.
- Rotate credentials when access changes or exposure is suspected.
- Avoid printing secrets in application logs or error messages.

Example variable names:

```dotenv
SMTP_HOST=
SMTP_PORT=
SMTP_USERNAME=
SMTP_PASSWORD=

RECAPTCHA_SITE_KEY=
RECAPTCHA_SECRET_KEY=

PAYMENT_PUBLIC_KEY=
PAYMENT_SECRET_KEY=

ANALYTICS_MEASUREMENT_ID=
MAPS_BROWSER_API_KEY=
```

These names are illustrative. Use the exact variable names required by the selected provider and project.

### Public versus private configuration

A browser-visible site key or measurement ID may be public by design, but must still be restricted according to provider guidance. A secret key, service credential or signing secret must remain server-side.

Never assume that a variable is private simply because it is stored in an environment file. Anything bundled into frontend JavaScript can be inspected by visitors.

---

## 5. SMTP and transactional email

Use a reliable SMTP provider or approved transactional email service for website-generated messages.

### Setup

- Confirm the sending domain and authorized sender address.
- Configure SMTP host, port, encryption and authentication correctly.
- Use provider-recommended TLS settings.
- Configure SPF, DKIM and DMARC with the domain owner.
- Use a verified sender identity.
- Keep credentials in secure server-side configuration.
- Use a consistent sender name and reply-to policy.
- Ensure email templates are responsive and readable.
- Avoid placing sensitive form data in subject lines.

### Form email behavior

- Validate the submission server-side.
- Sanitize values before inserting them into email content.
- Use safe HTML escaping in templates.
- Do not let user input control arbitrary recipient addresses or email headers.
- Set recipient addresses from trusted configuration.
- Prevent header injection.
- Provide a clear success or failure response to the visitor.
- Log delivery status without logging passwords or unnecessary personal data.

### Verification

- Submit a valid test form.
- Confirm the message reaches the intended inbox.
- Check spam/junk placement.
- Verify sender, reply-to, subject and message formatting.
- Test invalid submissions and SMTP failure handling.
- Confirm the visitor is not shown a false success message when delivery fails.

A successful SMTP connection does not prove inbox delivery. Verify actual receipt and review provider delivery logs where available.

---

## 6. Contact and enquiry forms

Forms are a frequent source of spam, data-quality issues and integration failures.

### Frontend

- Use labels associated with every input.
- Mark required fields clearly.
- Use appropriate input types and autocomplete attributes.
- Provide useful inline validation.
- Preserve valid values after recoverable errors.
- Prevent accidental repeated submissions.
- Show accessible success and error states.
- Ensure the form works on mobile and with keyboard navigation.

### Backend

- Repeat all validation on the server.
- Enforce field types and length limits.
- Trim and normalize values appropriately.
- Reject unexpected fields where appropriate.
- Escape output according to its destination.
- Apply rate limiting and abuse controls.
- Use CSRF protection where applicable.
- Avoid trusting hidden fields or browser-side validation.
- Store only information required for the stated purpose.
- Protect stored enquiries from unauthorized access.

### Form test cases

Test:

- Empty submission
- Whitespace-only values
- Missing required fields
- Invalid email and phone formats
- Minimum and maximum lengths
- Unicode and non-Latin characters
- Leading/trailing whitespace
- HTML and script-like input
- SQL-injection-like strings
- Very long payloads
- Repeated rapid submissions
- Expired or invalid CAPTCHA token
- Provider/email failure
- Mobile keyboard and autofill behavior

Do not rely on a single regex as the complete validation strategy. Define sensible business rules and validate on the server.

---

## 7. reCAPTCHA and bot protection

Use the provider's current documented integration method.

- Keep the site key and secret key in their correct contexts.
- Restrict keys to intended domains where supported.
- Verify tokens on the server.
- Validate token success, action and hostname where supported.
- Respect token expiry and single-use behavior.
- Handle provider timeout and service failure safely.
- Avoid treating the mere presence of a token as proof of verification.
- Ensure staging and production domains are configured correctly.
- Do not expose the secret key to the browser.

### Test cases

- Valid token
- Missing token
- Invalid token
- Expired token
- Token generated for a different action or hostname, where applicable
- Provider unavailable or timeout
- Form submission without JavaScript, if the intended fallback supports it

Bot protection should not make the form inaccessible. Provide an appropriate fallback or alternative contact method if verification fails repeatedly.

---

## 8. Maps and location embeds

Before embedding a map, confirm the exact business location and desired user experience.

- Use the correct address, place identifier or coordinates supplied by the project owner.
- Confirm the pin and directions resolve to the intended location.
- Restrict browser API keys by domain and API where supported.
- Do not expose server-side map service credentials.
- Avoid loading heavy map scripts before they are needed.
- Consider a static map, link or click-to-load approach for performance and privacy.
- Provide a text address and accessible link as an alternative.
- Check mobile layout and map interaction.
- Review provider billing, quotas and usage limits.

Do not invent coordinates or silently substitute a similarly named business.

---

## 9. Analytics, Tag Manager and consent

Use analytics only when required and approved for the website.

- Confirm the correct account, property and measurement ID.
- Avoid duplicate tracking installations.
- Define meaningful events and conversion actions.
- Use consistent event names and parameters.
- Do not send passwords, payment details, form contents or unnecessary personal data.
- Avoid putting personal information in URLs or analytics event labels.
- Respect applicable consent requirements and the site's privacy policy.
- Configure consent behavior before non-essential tracking where required.
- Exclude internal/test traffic where appropriate.
- Verify events using provider debugging tools.
- Document tags and triggers to prevent uncontrolled duplication.

Never claim analytics is working based only on a script being present. Verify that the intended events reach the correct property.

---

## 10. Payment gateway integrations

Payment processing requires a server-verified, provider-approved flow.

- Use the provider's official integration documentation or SDK.
- Keep secret keys server-side.
- Use test credentials and sandbox mode during development.
- Never trust the amount, currency, order owner or payment status supplied only by the browser.
- Create and verify payment sessions/orders server-side.
- Verify payment results using the provider's trusted response or signed webhook.
- Validate transaction reference, amount, currency and order association.
- Make webhook processing idempotent.
- Handle pending, successful, failed, cancelled, expired and refunded states.
- Do not store raw card data unless the system is specifically certified and designed to do so.
- Use provider-hosted or tokenized payment collection where appropriate.
- Do not mark an order paid from a frontend redirect alone.
- Record a safe audit trail without storing sensitive payment credentials.

### Payment test cases

- Successful test payment
- Declined payment
- User cancellation
- Pending payment
- Duplicate callback/webhook
- Invalid webhook signature
- Amount or currency mismatch
- Delayed provider response
- Refresh/back navigation
- Failed return redirect
- Refund flow, if included in scope

Do not enable live payments until the owner approves the production account and the complete test flow passes.

---

## 11. Webhooks and callback endpoints

Treat every incoming webhook as untrusted until verified.

- Verify provider signatures using the documented algorithm.
- Use the raw request body if the provider's signature scheme requires it.
- Enforce timestamp/replay protections where supported.
- Validate event type and payload schema.
- Check that the event belongs to the expected account or resource.
- Make processing idempotent.
- Store event identifiers to prevent duplicate processing.
- Return the provider-required response promptly.
- Move slow work to a queue when appropriate.
- Retry transient failures safely.
- Log event identifiers and outcomes, not secrets or unnecessary personal data.
- Reject malformed or unauthorized requests.

Do not assume webhooks arrive once or in chronological order. Design for duplicates, delays and retries.

---

## 12. External API integrations

For every external API:

- Use official API documentation.
- Confirm authentication and required scopes.
- Validate request and response schemas.
- Set connection and response timeouts.
- Handle non-success HTTP status codes.
- Handle rate limits and `Retry-After` where provided.
- Retry only safe operations and transient failures.
- Use exponential backoff with jitter where appropriate.
- Avoid infinite retry loops.
- Cache stable responses where allowed.
- Respect provider quotas and terms.
- Redact credentials and sensitive payloads from logs.
- Provide a user-friendly fallback when the provider is unavailable.

Do not build against guessed endpoints, undocumented fields or fabricated response formats.

---

## 13. Newsletter, CRM and lead-management integrations

- Confirm the destination list, audience or CRM pipeline.
- Obtain appropriate user consent before subscribing or sharing data.
- Map fields explicitly.
- Avoid sending unnecessary personal information.
- Handle duplicate contacts safely.
- Respect unsubscribe and suppression status.
- Verify double-opt-in behavior if required.
- Handle API errors without losing the original enquiry.
- Avoid exposing CRM credentials in frontend code.
- Test with designated test contacts before production use.

Do not silently subscribe a visitor to marketing communications merely because they submitted a contact form.

---

## 14. WordPress integration standards

- Prefer reputable, maintained plugins and official provider integrations.
- Check compatibility, update history, support and security posture.
- Avoid installing multiple plugins that perform the same task.
- Use hooks and filters rather than modifying plugin or core files.
- Keep custom integration code in an appropriate custom plugin or maintained theme layer.
- Use WordPress APIs for HTTP requests, options, nonces, capabilities and sanitization.
- Verify permissions server-side.
- Escape output at render time.
- Sanitize and validate input at the point of entry.
- Protect settings pages with capability checks and nonces.
- Do not expose private options through public REST endpoints.
- Keep plugin credentials in protected configuration where supported.
- Test integrations after plugin/theme updates.

Do not edit WordPress core or vendor plugin files to make an integration work.

---

## 15. React and Next.js integration standards

- Keep private provider calls on the server.
- Use server routes/actions or backend services for privileged operations.
- Validate request bodies on the server.
- Enforce authorization for every protected operation.
- Avoid placing secrets in `NEXT_PUBLIC_` or other client-exposed variables.
- Do not trust client-side role checks as authorization.
- Handle loading, empty, success and error states.
- Prevent duplicate form submissions.
- Use appropriate caching and revalidation behavior.
- Avoid exposing raw provider errors to visitors.
- Test server-side and browser-side behavior separately.

A hidden UI element is not an access-control mechanism.

---

## 16. Scheduled tasks and background processing

Use scheduled jobs only when a website requirement needs them, such as:

- Scheduled content publishing
- Expiring temporary records
- Routine cleanup
- Approved report generation
- Provider synchronization
- Cache warming
- Maintenance notifications

Rules:

- Define the schedule and timezone explicitly.
- Prevent overlapping executions where needed.
- Make jobs safe to retry.
- Log start, finish, outcome and useful counts.
- Avoid logging secrets or sensitive payloads.
- Alert on repeated failures where monitoring exists.
- Keep execution time within platform limits.
- Provide a safe manual recovery or rerun method.
- Ensure the job cannot be triggered publicly without authorization.

Do not add cron jobs or background workers without documenting their purpose, frequency and ownership.

---

## 17. Reliability and failure handling

Every important integration should define its failure behavior.

| Failure | Expected behavior |
|---|---|
| Provider timeout | Stop waiting after a defined timeout; show a useful message |
| Rate limit | Respect provider guidance and retry safely |
| Invalid credentials | Record a sanitized error and alert the maintainer |
| Invalid response | Reject it safely; do not treat it as success |
| Duplicate request | Prevent duplicate side effects where possible |
| Provider outage | Use a documented fallback or graceful unavailable state |
| Webhook retry | Process idempotently |
| Email delivery failure | Report failure honestly and retain/retry safely if designed |

### Reliability rules

- Set explicit timeouts.
- Use bounded retries.
- Use exponential backoff where appropriate.
- Make side-effecting operations idempotent.
- Separate temporary failures from permanent failures.
- Avoid exposing internal stack traces to visitors.
- Provide useful operational logs.
- Do not silently discard important enquiries or transactions.

For critical forms, consider a safe server-side persistence or queue strategy so a temporary email provider failure does not automatically destroy the visitor's submission.

---

## 18. Privacy and data protection

- Collect only data needed for the stated website purpose.
- Explain relevant collection and third-party sharing in the privacy policy.
- Obtain consent where required.
- Define retention and deletion practices.
- Restrict access to submissions and integration logs.
- Avoid sending personal data to analytics or unrelated providers.
- Use HTTPS for data in transit.
- Review provider data processing and regional requirements where applicable.
- Do not include personal data in public URLs or debug logs.
- Provide a contact route for privacy requests where required.

Do not assume that using a well-known provider automatically makes a website privacy-compliant.

---

## 19. Integration testing checklist

For every integration, test the full user journey rather than only checking that a script or plugin is installed.

- [ ] Correct provider account and project selected.
- [ ] Correct environment credentials configured.
- [ ] No secrets exposed in browser source or network responses.
- [ ] Valid request succeeds.
- [ ] Invalid request is rejected safely.
- [ ] Timeout and provider failure handled.
- [ ] Rate-limit behavior considered.
- [ ] Duplicate submissions/events handled.
- [ ] Server-side verification completed.
- [ ] Mobile and keyboard behavior checked where user-facing.
- [ ] Consent and privacy behavior checked where applicable.
- [ ] Logs are useful and sanitized.
- [ ] Staging and production settings are distinct.
- [ ] Actual provider-side result verified.
- [ ] Documentation and owner handover completed.

---

## 20. Production release checklist

Before enabling a live integration:

- [ ] Business owner has approved the provider and intended behavior.
- [ ] Production account and domain are verified.
- [ ] Live credentials are stored securely.
- [ ] Test credentials are not active in production.
- [ ] Provider domain restrictions and permissions are configured.
- [ ] Privacy policy and consent behavior are reviewed.
- [ ] Server-side validation and authorization are enabled.
- [ ] Webhook signatures are verified where applicable.
- [ ] Duplicate/retry behavior is tested.
- [ ] Failure states are understandable.
- [ ] Monitoring or provider logs are accessible.
- [ ] Live test is completed using an approved method.
- [ ] Rollback or disable procedure is documented.

---

## 21. Claude Code implementation instructions

When asked to add or repair a website integration:

1. Read the project `CLAUDE.md` and applicable project standards.
2. Query Graphify for existing integrations, architecture, environment configuration and known decisions.
3. Inspect the current implementation before changing it.
4. Confirm the provider, account, API version and official documentation.
5. Identify data flows, trust boundaries and required secrets.
6. Check whether an existing plugin, SDK or service already handles the requirement.
7. Avoid duplicate integrations and unnecessary dependencies.
8. Implement server-side validation and authorization.
9. Keep private credentials out of frontend code and documentation.
10. Add tests for success, invalid input, duplicate events and provider failure.
11. Verify the actual provider-side result where access is available.
12. Update project documentation, status and Graphify with verified implementation details.

### Stop and ask before

- Enabling live payment processing
- Sending real marketing messages or bulk email
- Changing DNS email records
- Modifying production provider credentials
- Accessing or exporting customer data
- Changing privacy or consent behavior materially
- Enabling a paid provider feature or incurring new costs
- Removing an existing integration that may be in use

Do not invent API endpoints, account IDs, provider capabilities or successful test results. If access to a provider account is unavailable, clearly state which verification remains outstanding.

---

## 22. Definition of done

An integration is complete only when:

- Its business purpose and owner are clear.
- The architecture and data flow are documented.
- Credentials are securely configured.
- Server-side validation and security controls are in place.
- Success and failure paths are tested.
- Duplicate and retry behavior is safe where relevant.
- Privacy and consent requirements are addressed.
- The actual provider-side outcome is verified where access permits.
- Production configuration is reviewed and approved.
- Project status and Graphify reflect verified facts.

**Core principle:** An integration is not complete because it has been connected. It is complete when the full website workflow is secure, reliable, tested and verifiably working.
