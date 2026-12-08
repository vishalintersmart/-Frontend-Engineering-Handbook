# Universal Forms, Validation, SMTP & Email Delivery Standard

**Document type:** Reusable web forms and email-delivery engineering standard  
**Applies to:** HTML websites, WordPress, React, Next.js, PHP/Laravel and other web applications  
**Purpose:** Build reliable, secure, accessible forms and ensure submitted data is validated, processed, delivered and observable.

---

## 1. Objective

A form is not complete merely because a visitor can click Submit.

Every form must have a verified end-to-end workflow:

1. The visitor can understand and complete the form.
2. Input is validated in the browser for usability.
3. Input is validated again on the server for security and correctness.
4. The server processes the submission safely.
5. The intended notification or transactional email is generated.
6. Email delivery is verified through the configured mail transport.
7. The visitor receives clear success or failure feedback.
8. Administrators can investigate failures without exposing sensitive data.

Do not report a form as working solely because its button responds or a success message appears.

---

## 2. Inventory every form

Before implementation or testing, inspect all pages and record every form.

For each form, document:

- Form name and page/route.
- Business purpose.
- Field names and field types.
- Required and optional fields.
- Validation rules.
- Submission endpoint or handler.
- Destination email address or recipients.
- Whether the visitor receives an acknowledgement.
- Whether data is stored in a database or CRM.
- Spam protection method.
- Consent and privacy requirements.
- Success and failure behavior.
- Dependencies and integrations.

Include contact forms, quote requests, booking enquiries, newsletter subscriptions, login, registration, password reset, checkout, feedback, application and file-upload forms where applicable.

Do not overlook forms hidden in modals, footers, mobile menus, landing pages or embedded third-party widgets.

---

## 3. Form UX and field design

Use clear, concise labels. Do not rely on placeholder text as the only label.

For each field:

- Provide a visible and programmatically associated label.
- Indicate required fields clearly.
- Explain unusual formats or restrictions.
- Use the correct input type.
- Provide useful autocomplete attributes where appropriate.
- Preserve entered values after recoverable validation errors.
- Avoid asking for unnecessary personal information.
- Group related fields logically.
- Keep the form usable on small screens.
- Make the submit action and its current state obvious.

Use suitable input types such as:

- `text`
- `email`
- `tel`
- `url`
- `number`
- `date`
- `time`
- `password`
- `file`

Choose input types based on the actual data and supported user workflow.

### Submission states

Design and test the following states:

- Initial / untouched.
- Focused.
- Invalid field.
- Form-level validation error.
- Submitting.
- Successful submission.
- Server failure.
- Network timeout or connection loss.
- Duplicate submission prevention.

Disable or otherwise protect the submit action while a request is being processed, but do not leave the visitor permanently blocked if the request fails.

---

## 4. Client-side validation

Client-side validation improves usability. It is not a security boundary.

Use native HTML validation where suitable, supplemented by clear custom messages when necessary.

Validate:

- Required fields.
- Email format.
- Telephone format where the project defines an expected format.
- Minimum and maximum lengths.
- Numeric ranges.
- URL format.
- Date and time constraints.
- File type and size hints.
- Conditional field requirements.
- Consent checkboxes where legally or operationally required.

Validation messages should explain how to correct the problem.

Avoid overly restrictive validation that rejects legitimate international names, addresses, phone numbers or email addresses.

Do not use a single complicated regular expression as a substitute for sensible field validation.

---

## 5. Server-side validation and processing

Every submission must be validated on the server, even if the browser has already validated it.

Server-side controls should include:

- Required-field checks.
- Data type and format validation.
- Length and range limits.
- Allowlisted values for select/radio options.
- File upload validation.
- Request method validation.
- CSRF protection where applicable.
- Authorization checks for authenticated actions.
- Rate limiting or abuse controls.
- Safe handling of malformed or unexpected input.

Treat all submitted values as untrusted.

Use parameterized database queries or the framework's safe query APIs. Do not concatenate raw user input into SQL, shell commands or executable code.

Do not trust hidden fields, disabled fields, browser validation, JavaScript checks or values supplied by the client.

---

## 6. Output escaping and email-header safety

Prevent injection and cross-site scripting.

- Escape output for the context in which it is rendered.
- Sanitize values only where a defined content policy requires it.
- Do not treat sanitization as a replacement for output escaping.
- Do not place untrusted input directly into email headers.
- Reject carriage-return and line-feed characters in values used for email addresses or headers.
- Validate recipient addresses against trusted configuration.
- Never let a visitor choose arbitrary internal notification recipients.
- Do not render submitted HTML as trusted markup.
- Avoid exposing raw server errors or stack traces to visitors.

Use framework-specific escaping and validation APIs rather than writing custom security utilities without need.

---

## 7. CSRF, spam and abuse prevention

Choose controls appropriate to the form's risk and traffic.

Possible controls include:

- CSRF tokens.
- Honeypot fields.
- Submission rate limits.
- Minimum completion-time checks.
- CAPTCHA or reCAPTCHA where justified.
- Server-side duplicate detection.
- Abuse monitoring.
- File upload restrictions.
- Origin or referer checks as supplementary signals, not as the only protection.

Do not assume CAPTCHA alone prevents spam. Do not introduce intrusive challenges unnecessarily.

For public forms, verify that abuse controls do not block legitimate users, assistive technology or mobile visitors.

Document the chosen protection and its configuration requirements.

---

## 8. File uploads

If a form accepts files, implement server-side controls.

Verify:

- Allowed extensions.
- Actual file content or MIME type.
- Maximum file size.
- Maximum number of files.
- Safe generated filenames.
- Storage location outside executable public paths where practical.
- Malware scanning where required by the risk profile.
- Authorization for file access.
- Retention and deletion policy.
- Safe download headers.
- Failure behavior for interrupted uploads.

Never trust the browser-supplied filename or MIME type alone. Do not allow uploaded files to execute as scripts.

Test empty, oversized, unsupported, corrupted and valid files.

---

## 9. Email architecture

Identify the correct email category before configuring delivery.

### Common categories

- **Form notification:** Sends a visitor's enquiry to the business.
- **Visitor acknowledgement:** Confirms that the enquiry was received.
- **Transactional email:** Password reset, account verification, order update or other system event.
- **Administrative alert:** Notifies an internal team of an event.
- **Marketing email:** Promotional or subscription-based communication requiring appropriate consent and unsubscribe handling.

Do not treat marketing email as equivalent to a transactional notification. Apply the appropriate consent, preference and legal requirements.

### Recommended delivery flow

1. Receive the submission.
2. Validate and authorize it.
3. Apply abuse controls.
4. Persist the record if the workflow requires it.
5. Queue or dispatch the email.
6. Record a safe delivery attempt/result.
7. Return a clear response to the visitor.

For important transactional workflows, consider a durable queue or outbox pattern so an email-provider outage does not silently lose the event.

Do not claim that an email was delivered merely because the application accepted the submission or the SMTP server accepted the message. These are different stages.

---

## 10. SMTP configuration

Use an authenticated SMTP service or a trusted transactional email provider appropriate to the project.

Configuration should be stored outside source code.

Typical environment variables:

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.example.com
MAIL_PORT=587
MAIL_USERNAME=your-smtp-username
MAIL_PASSWORD=your-smtp-password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=no-reply@example.com
MAIL_FROM_NAME="Website Name"
```

These are illustrative names and values. Use the exact variable names and supported configuration for the framework or plugin in the project.

### SMTP security requirements

- Use TLS or SSL as required by the provider.
- Use the provider's correct host and port.
- Use authenticated credentials.
- Store credentials in environment configuration or a secrets manager.
- Never commit passwords, app passwords, API keys or SMTP tokens to Git.
- Never place credentials in frontend JavaScript.
- Restrict access to production environment files.
- Exclude secrets from Graphify, project notes, logs and screenshots.
- Rotate credentials if they are exposed.
- Use separate credentials for development and production where practical.

Common SMTP configurations include submission over port 587 with STARTTLS or port 465 with implicit TLS. Confirm the provider's current instructions rather than assuming one setting works everywhere.

---

## 11. Sender identity, From and Reply-To

Configure sender identity correctly.

- Use a sender address on a domain authorized by the email provider.
- Use a stable, recognizable From name.
- Set Reply-To to the visitor's validated email when the business needs to reply directly.
- Do not set the visitor's email as the From address for a website notification.
- Keep internal recipients in trusted server configuration.
- Avoid exposing recipient lists unnecessarily.

Example:

```text
From: Website Enquiries <website@example.com>
Reply-To: visitor@example.net
To: enquiries@example.com
Subject: New website enquiry
```

This is an illustrative structure. The actual addresses must be configured for the project.

---

## 12. SPF, DKIM and DMARC

For production domains, verify the email authentication configuration with the domain owner or mail administrator.

- **SPF:** Authorizes the services permitted to send mail for the domain.
- **DKIM:** Allows receiving systems to verify a cryptographic signature.
- **DMARC:** Defines policy and reporting for messages that fail domain alignment/authentication checks.

Check:

- The sending provider is included in the correct SPF policy.
- DKIM signing is enabled and DNS records are published correctly.
- DMARC exists and is aligned with the actual sending setup.
- Existing DNS records are reviewed before changes.
- There are no duplicate SPF records.
- Changes are verified using authoritative DNS and provider diagnostics.

Do not overwrite existing DNS records blindly. Coordinate with the domain owner and preserve other legitimate mail services.

---

## 13. WordPress forms and SMTP

For WordPress projects:

- Identify the active form plugin or custom handler.
- Verify the actual submission processing path.
- Configure SMTP using an approved plugin or project-specific integration.
- Avoid installing multiple plugins that compete to control mail delivery.
- Use the provider's authenticated credentials.
- Configure From and Reply-To correctly.
- Verify admin notification and visitor acknowledgement separately.
- Test spam protection and file uploads.
- Check plugin logs and WordPress/PHP logs safely.
- Confirm the email configuration survives deployment and plugin updates.

If using a custom PHP handler, use WordPress APIs where appropriate, validate nonces and sanitize/escape values correctly. Do not rely on the default PHP `mail()` function as proof of reliable delivery.

---

## 14. React and Next.js forms

Never send SMTP credentials or provider secrets from browser-side React code.

Use a secure server-side route, server action or backend service.

Verify:

- Client and server validation.
- Request size limits.
- CSRF/origin protections appropriate to the architecture.
- Authentication and authorization where required.
- Rate limiting.
- Safe error responses.
- Email dispatch on the server.
- Environment variables are server-only.
- Secrets are not exposed through public-prefixed variables.
- Loading, success and failure states are accurate.
- Duplicate submissions are controlled.

For Next.js, do not expose private variables using `NEXT_PUBLIC_` or equivalent client-exposed configuration.

---

## 15. PHP and Laravel form/email handling

For PHP/Laravel applications:

- Use framework validation rules.
- Use CSRF middleware for browser form submissions.
- Use authorization policies for protected actions.
- Use Laravel Mail/Mailable or the project's supported mail abstraction.
- Store credentials in environment configuration.
- Use queues for workflows that require resilient delivery.
- Configure queue retries and failure handling.
- Monitor failed jobs.
- Avoid logging complete sensitive form payloads.
- Validate file uploads and store them securely.

For plain PHP, implement equivalent validation, CSRF, rate limiting, safe database access and secure mail handling. Prefer established libraries over hand-built SMTP implementations.

---

## 16. Email templates and content

Email templates should be clear and usable across common email clients.

- Use a meaningful subject.
- Identify the website or organization.
- Include only information required by the recipient.
- Use readable typography and spacing.
- Keep layouts simple and robust.
- Include a plain-text alternative where supported.
- Use absolute URLs for hosted assets.
- Do not rely on JavaScript.
- Avoid sensitive data in subject lines.
- Avoid unnecessary attachments.
- Ensure acknowledgement emails do not imply approval or completion when only receipt is confirmed.

Test both HTML and plain-text output where applicable.

---

## 17. Error handling and visitor feedback

Show visitors a clear result without disclosing internal implementation details.

### Success

Use wording that accurately reflects the processing stage, for example:

> Thank you. Your enquiry has been received. Our team will review it and contact you if further information is needed.

Only show this after the application has successfully accepted the submission according to the project's defined workflow.

### Failure

Provide a useful message and a safe next step:

> We could not submit your enquiry right now. Please try again shortly or contact us using the details on this page.

Do not show SMTP hostnames, usernames, passwords, API responses, stack traces or server paths.

If email delivery fails after the form record is safely stored, do not tell the visitor that the enquiry was lost. Use the application's actual processing state and provide a retry or operational recovery path.

---

## 18. Logging, monitoring and retries

Record enough information to diagnose delivery failures without collecting unnecessary personal data.

Useful operational metadata:

- Submission ID.
- Form identifier.
- Timestamp.
- Processing status.
- Mail provider or transport.
- Attempt count.
- Provider message/reference ID, where safe.
- Error category and sanitized diagnostic message.

Avoid logging:

- Passwords.
- SMTP credentials.
- API keys.
- Full payment details.
- Authentication tokens.
- Unnecessary personal information.
- Complete file contents.

For queued email:

- Define retry policy.
- Use sensible backoff.
- Prevent duplicate messages where possible.
- Record permanently failed jobs.
- Provide an operational way to inspect and retry eligible failures.
- Alert the responsible team when critical delivery fails.

Do not retry indefinitely or create a duplicate-email storm.

---

## 19. Privacy, consent and retention

Collect only data necessary for the stated purpose.

- Explain why information is collected.
- Link to the relevant privacy notice.
- Obtain consent where required.
- Do not pre-check optional marketing consent.
- Keep marketing subscriptions separate from enquiry submission where appropriate.
- Define retention and deletion requirements.
- Restrict access to submissions.
- Protect exports and email recipients.
- Avoid sending sensitive data to broad distribution lists.

Legal requirements depend on jurisdiction, data type and business context. Confirm the applicable policy with the organization; do not invent compliance claims.

---

## 20. End-to-end form test matrix

Test each form with the following scenarios.

| Test ID | Scenario | Expected result |
|---|---|---|
| FORM-001 | Submit valid data | Accepted and processed correctly |
| FORM-002 | Submit all fields empty | Required errors shown |
| FORM-003 | Invalid email | Clear validation error |
| FORM-004 | Invalid phone format | Correct rule applied without rejecting valid formats unnecessarily |
| FORM-005 | Exceed maximum length | Request safely rejected or field error shown |
| FORM-006 | Unexpected select value | Server rejects value |
| FORM-007 | Script/HTML payload | Safely handled; no script execution |
| FORM-008 | Repeated rapid submission | Duplicate/abuse protection works |
| FORM-009 | CSRF token missing/invalid | Request rejected where CSRF applies |
| FORM-010 | SMTP unavailable | Failure is logged and recovery path works |
| FORM-011 | Wrong recipient configuration | Detected in test; no false success claim |
| FORM-012 | Visitor acknowledgement | Correct recipient and content |
| FORM-013 | File too large | Rejected safely |
| FORM-014 | Unsupported file type | Rejected safely |
| FORM-015 | Mobile virtual keyboard | Fields and submit action remain usable |
| FORM-016 | Network interrupted | Clear state; no misleading success |
| FORM-017 | Email header injection attempt | Rejected or safely neutralized |
| FORM-018 | Consent unchecked | Correct policy enforced |
| FORM-019 | Successful database save, failed email | Record retained and delivery failure recoverable |
| FORM-020 | Retry after transient failure | No unintended duplicate processing |

Also test in supported browsers and mobile devices using the Browser Compatibility & Cross-Device Testing Standard.

---

## 21. SMTP verification procedure

Perform verification in a controlled test environment before production.

1. Confirm SMTP host, port, encryption and authentication with the provider.
2. Confirm sender identity is authorized.
3. Confirm credentials are stored securely.
4. Send a test message to an approved test mailbox.
5. Verify it arrives in the inbox or identify its spam/quarantine status.
6. Inspect sender, Reply-To, subject, content and formatting.
7. Check SPF, DKIM and DMARC results in the received message headers or provider diagnostics.
8. Test the actual website form.
9. Verify admin notification and visitor acknowledgement independently.
10. Simulate an SMTP failure and confirm the application's failure handling.
11. Review logs for secrets or unnecessary personal data.
12. Record the test date, environment and result.

A successful SMTP connection is not proof of inbox placement. A provider accepting a message is not proof that the recipient received or read it.

---

## 22. Claude Code implementation and QA instructions

When asked to build, fix or test forms and email delivery:

1. Read the project `CLAUDE.md` and relevant WordPress, backend, security, QA and deployment standards.
2. Inspect all pages and identify every form and submission handler.
3. Query Graphify for existing form architecture, mail provider, environment variable names, known issues and previous decisions.
4. Inspect the actual framework and existing plugins/libraries before selecting an implementation.
5. Preserve approved page content and design unless a redesign is explicitly requested.
6. Build an inventory and field-to-handler mapping.
7. Implement accessible client-side validation and authoritative server-side validation.
8. Add CSRF, rate limiting, spam protection and upload restrictions according to the risk.
9. Keep SMTP credentials and provider secrets server-side.
10. Configure sender, recipient and Reply-To according to the approved business workflow.
11. Verify SPF, DKIM and DMARC with the responsible domain administrator where production email is in scope.
12. Test valid, invalid, empty, malicious, duplicate and failure scenarios.
13. Verify actual email receipt using an approved test mailbox.
14. Test mobile usability and supported browsers.
15. Capture evidence and report defects honestly.
16. Update Graphify with verified architecture, decisions, environment variable names (never secret values), test results and unresolved issues.

Do not silently replace the mail provider, change production DNS, expose credentials, install duplicate plugins or alter business recipients without approval.

---

## 23. Delivery checklist

Before marking the form/email task complete:

- [ ] All forms are inventoried.
- [ ] Field labels and required indicators are clear.
- [ ] Client-side validation works.
- [ ] Server-side validation works.
- [ ] CSRF and abuse controls are appropriate.
- [ ] Output and email headers are safe.
- [ ] File uploads are restricted and tested, if applicable.
- [ ] SMTP credentials are stored securely.
- [ ] Sender and Reply-To are correct.
- [ ] Admin notification is tested.
- [ ] Visitor acknowledgement is tested, if required.
- [ ] SPF, DKIM and DMARC are checked where applicable.
- [ ] Success and failure feedback is accurate.
- [ ] Logs do not expose secrets or unnecessary personal data.
- [ ] Retry and failure handling are defined.
- [ ] Privacy and consent behavior is verified.
- [ ] Mobile and browser behavior is tested.
- [ ] Evidence and test report are prepared.
- [ ] Graphify/project documentation is updated.

---

## 24. Definition of done

A form and its email workflow are complete only when:

- The full submission path is understood and documented.
- Valid submissions are processed correctly.
- Invalid and malicious submissions are safely rejected.
- Visitor feedback reflects the real processing outcome.
- Required notifications are verified end to end.
- Email authentication and sender identity are configured appropriately.
- Delivery failures are observable and recoverable.
- Sensitive information is protected.
- Supported browsers and mobile devices are tested.
- Outstanding limitations are documented.
- No production credentials or secrets are committed to the repository.

**Core principle:** A form is complete when its data is safely validated, processed and retained as intended—and its communication workflow has been verified, not merely when the submit button displays a success message.
