# 36 – Forms, Validation and Email Delivery

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every form that sends data or email, on every stack (HTML/PHP, Laravel, WordPress, Next.js).
>
> **Related Chapters:** 14 Accessibility (form labels), 32 §9 (form UI checks), 33 §8 (WordPress forms). Deep reference: `standards/UNIVERSAL_FORMS_VALIDATION_SMTP_EMAIL_DELIVERY_STANDARD.md`.

A form is complete when its data is safely validated, processed and retained as intended and its email workflow has been **verified**. A success message on screen is not proof.

---

# 1. Inventory first

List every form and its handler: fields, required rules, validation, recipients, acknowledgement email, storage, spam control. Map each field to its handler before building.

# 2. Validation

- **Client side** is for usability only, never a security boundary. Use native HTML validation plus clear messages that say how to fix the problem. Do not reject legitimate international names, phones or emails. Do not use one giant regex instead of sensible field rules.
- **Server side** is authoritative and always runs: required, type and format, length and range limits, allowlisted values for select/radio, request method, CSRF where applicable, authorization, rate limiting. Treat hidden and disabled fields and all client values as untrusted.
- Use parameterized queries or the framework's safe query API. Never concatenate input into SQL, shell commands or code.

# 3. Output and email-header safety

- Escape output for its context. Sanitizing is not a substitute for escaping.
- Reject CR/LF in any value used in an email header or address. Never let a visitor choose an internal recipient. Recipients come from trusted server config.
- Never render submitted HTML as trusted markup. Never show raw server errors or stack traces.

# 4. Abuse prevention

Choose controls to fit the risk: CSRF token, honeypot, rate limit, minimum completion time, CAPTCHA/reCAPTCHA where justified, duplicate detection, upload limits. CAPTCHA alone does not stop spam. Check the controls do not block assistive technology or mobile users. Document the choice. Verify reCAPTCHA actually loads (`typeof grecaptcha` is not `undefined`).

# 5. File uploads

Allowlist extensions, check real content/MIME, set max size and count, generate safe filenames, store outside executable public paths, never let uploads execute as scripts, define retention. Test empty, oversized, unsupported, corrupted and valid files.

# 6. Email architecture

Separate the categories: form notification, visitor acknowledgement, transactional, administrative alert, marketing (needs consent and unsubscribe). Flow: receive → validate and authorize → abuse controls → persist if required → queue or send → record the safe result → respond. For important events use a queue or outbox so a provider outage does not lose the submission.

Accepting the submission, SMTP accepting the message, and the recipient receiving it are three different stages. Do not claim the later ones from the earlier ones.

# 7. SMTP configuration

- Authenticated SMTP or a trusted transactional provider. TLS/SSL. Provider's real host and port (587 STARTTLS or 465 implicit TLS; confirm with the provider).
- Credentials live in environment config or a secrets manager. Never in Git, frontend JS, logs, screenshots or Graphify. Rotate if exposed. Separate dev and production credentials.
- Illustrative names only: `MAIL_MAILER`, `MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD`, `MAIL_ENCRYPTION`, `MAIL_FROM_ADDRESS`, `MAIL_FROM_NAME`. Use the exact names the framework or plugin expects. Commit `.env.example` with placeholders only.
- WordPress: find the real form plugin or handler, configure SMTP with one approved plugin, never two plugins fighting over mail delivery.

# 8. Sender identity and DNS

- `From` is on a domain the provider authorizes, with a stable name. `Reply-To` is the validated visitor email. Never use the visitor's address as `From`.
- Production domains: SPF includes the sender, DKIM signing on, DMARC present and aligned, no duplicate SPF records. Review existing DNS first and coordinate with the domain owner. Never change MX/SPF/DKIM/DMARC as a side effect of a website deploy.

# 9. Feedback, logging, retries

- Success text matches the real processing state ("Your enquiry has been received…"), shown only after the workflow accepted it. Failure text gives a safe next step and no SMTP host, user, response or path.
- If the record is stored but the email fails, do not tell the visitor it was lost. Keep the record and make delivery recoverable.
- Log submission ID, form ID, timestamp, status, transport, attempt count, provider reference, sanitized error. Never log passwords, tokens, payment data or unnecessary personal data.
- Retries: backoff, no duplicate-email storm, permanent failures recorded and inspectable, alert on critical failures.

# 10. Privacy

Collect only what is needed. Link the privacy notice. Get consent where required. Never pre-check marketing consent. Define retention. Restrict access to submissions and exports. Confirm legal requirements with the organization; do not invent compliance claims.

# 11. End-to-end test matrix

Run for every form, on supported browsers and a real phone:

| Scenario | Expected |
|----------|----------|
| Valid data | Accepted and processed |
| All fields empty | Required errors |
| Invalid email / phone | Clear error, valid formats not rejected |
| Over max length | Safely rejected |
| Unexpected select value | Server rejects |
| Script/HTML payload | No execution |
| Rapid repeat submit | Duplicate/abuse protection works |
| CSRF token missing | Rejected |
| SMTP down | Logged, recovery path works, no false success |
| Wrong recipient config | Caught in test |
| Visitor acknowledgement | Correct recipient and content |
| File too large / wrong type | Rejected safely |
| Mobile keyboard | Fields and submit usable |
| Network interrupted | Clear state, no false success |
| Email header injection attempt | Rejected |
| Consent unchecked | Policy enforced |
| DB saved, email failed | Record kept, recoverable |
| Retry after transient failure | No duplicate processing |

# 12. SMTP verification procedure

1. Confirm host, port, encryption, auth with the provider. 2. Confirm the sender identity is authorized. 3. Confirm credentials are stored securely. 4. Send to an approved test mailbox. 5. Check inbox vs spam. 6. Inspect From, Reply-To, subject, formatting. 7. Check SPF/DKIM/DMARC in the received headers. 8. Test the real form. 9. Verify admin notification and visitor acknowledgement separately. 10. Simulate an SMTP failure. 11. Check logs for secrets. 12. Record date, environment, result.

A connection succeeding is not proof of inbox placement.

# Delivery checklist

- [ ] Forms inventoried and mapped to handlers.
- [ ] Client and server validation work.
- [ ] CSRF and abuse controls fit the risk. reCAPTCHA loads.
- [ ] Output and email headers safe. Uploads restricted and tested.
- [ ] SMTP credentials stored securely. `.env.example` placeholders only.
- [ ] Sender and Reply-To correct. SPF, DKIM, DMARC checked.
- [ ] Admin notification and visitor acknowledgement tested with a real mailbox.
- [ ] Success and failure messages match reality.
- [ ] Logs hold no secrets or needless personal data. Retry and failure handling defined.
- [ ] Consent and privacy behaviour verified.
- [ ] Mobile and browsers tested. Evidence and test report prepared.
- [ ] Client's recipient email set before handover.

# Definition of done

The whole path is documented. Valid submissions work. Invalid and malicious ones are safely rejected. Visitor feedback reflects the real outcome. Notifications are verified end to end. Delivery failures are observable and recoverable. No secrets are in the repository. Remaining limitations are written down.
