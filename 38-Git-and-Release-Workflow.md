# 38 – Git and Release Workflow

> **Status:** Mandatory Engineering Standard
>
> **Applies To:** Every project under Git, every deployment.
>
> **Related Chapters:** 22 Delivery, 34 WordPress Deployment (cPanel commands), 39 Launch and Handover. Deep reference: `standards/UNIVERSAL_GIT_DEPLOYMENT_DEVOPS_STANDARD.md`.

---

# 1. Branches

Use the repository's existing strategy unless there is a clear reason to change it. Small projects: protected `main` plus short-lived branches. Larger: `main`, `develop`, `feature/*`, `fix/*`, `hotfix/*`.

- One feature, fix or change per branch. Pull the latest target before starting. Avoid long-lived drifting branches. Resolve conflicts deliberately.
- Never force-push a shared branch without coordination. Protect production branches from unreviewed pushes where possible.
- Names: `feature/contact-form-api`, `fix/mobile-navigation-overflow`, `hotfix/production-login-error`.

# 2. Commits

Format `type: summary` with `feat`, `fix`, `refactor`, `test`, `docs`, `perf`, `chore`.

- Related changes together, no giant mixed commits. Review the diff first. No debug code, no secrets, no local env files. Run relevant checks before committing. Do not rewrite shared history without approval.

# 3. Pull requests

Include: purpose, linked task, key decisions, screenshots for UI changes, tests actually run and their results, migration or config implications, security and performance notes, known limitations.

Review the real diff, not the author's summary: correctness and scope, security and permissions, data integrity, accessibility and responsive behaviour, performance, secrets and config, docs.

# 4. Secrets and credentials

**Never store a raw secret in Git, Markdown, a README, a screenshot, CI logs or Graphify.** That covers GitHub/GitLab tokens, hosting and cPanel passwords, SSH private keys, DB credentials, SMTP passwords, API keys, cloud keys, service-role keys and production admin logins.

- Use a password or secret manager, CI protected variables, local `.env` outside Git, and `.env.example` with placeholders only.
- Short-lived, scoped tokens. Rotate on exposure or access change. Separate staging and production credentials. Redact secrets from logs and reports.
- Anything in browser JavaScript or HTML is public. A public frontend env var is not a secret.
- If a secret was pasted anywhere, treat it as leaked and rotate it.

# 5. Repository and server access

- Individual accounts, MFA, least-privilege permissions, scoped expiring tokens, a deploy key or service identity instead of a broad personal token, revoke access that is no longer needed.
- Never embed a token in a remote URL, shell history or script. Use a credential helper or SSH key.
- SSH keys over passwords. Private keys outside the repo, protected locally. Verify host keys. No routine root login. Restrict filesystem permissions. Never run a destructive server command without confirming the target path, environment and recovery plan.

# 6. Environments

Keep development, staging and production separate, each with its own config and credentials. Staging mirrors production closely enough to be a real test. Staging stays `noindex` and access-protected (Chapter 37).

# 7. Backup and recovery

Define what is backed up (DB, uploads, source, config), frequency, retention, storage and access controls, restore procedure, owner, and recovery objectives.

- Backups are never public. Check each backup succeeded. Test restoring according to risk. Back up before risky releases and migrations. Keep dumps out of public repositories and public web directories. Record recovery limits.
- A backup that has never been restored may not be a recovery plan.

# 8. Releases and rollback

Every production release has a recovery approach proportionate to its risk. Record: release identifier and commit, previous known-good version, migration compatibility, file/media and config changes, cache effects, rollback steps, data-loss risks, verification steps, approval owner.

Do not blindly revert code when the database changed incompatibly. Plan a forward fix or a safe migration.

Prefer small, frequent releases. Never overwrite a production database with a local one without a verified backup and explicit approval (Chapter 34).

# 9. DNS, domains and SSL

Before changing DNS: confirm ownership and authorization, record the current records, identify email records (MX, SPF, DKIM, DMARC) and any CDN or proxy, confirm the target and TTL, confirm certificate coverage and renewal, plan a rollback.

**Do not change MX, SPF, DKIM or DMARC as a side effect of a website deployment.** After changes verify the preferred hostname, HTTP to HTTPS redirect, certificate validity, no loops, correct content, no mixed content, and that email records are intact.

# 10. Post-deployment verification

After every production deployment, test the live system and record the URL, commit or release, and results.

- **Application:** homepage and critical routes, main workflows, auth and roles, forms, APIs and integrations, images, fonts and assets, no console or network errors, no unexpected 404/500.
- **Infrastructure:** DNS, valid HTTPS, required response headers (Chapter 32 §7), logs clean, backups and scheduled jobs running.
- **SEO and performance:** correct indexing directives (staging restrictions not accidentally kept, or kept as required), sitemap and canonicals, measured performance, caching.

# 11. Hotfix workflow

1. Confirm impact and affected service. 2. Find the last known-good release. 3. Reproduce safely. 4. Hotfix from the approved production baseline. 5. No unrelated refactors. 6. Targeted tests and critical regression checks. 7. Get the required emergency approval. 8. Deploy via the authorized process. 9. Verify live. 10. Monitor for recurrence. 11. Record incident and root cause. 12. Update project notes.

Urgency never justifies exposing secrets, skipping all verification or making uncontrolled destructive changes.

# 12. Claude Code rules for Git and deploys

- Commit or push only when asked. Branch first if on the default branch.
- Never deploy to production, change DNS, run destructive DB commands, overwrite backups or modify live config without explicit authorization.
- Create a reversible checkpoint before risky or broad changes.
- Never disable a security control to make a test pass. State any temporary test-only exception and restore it.

# Release checklist

- [ ] Branch focused, up to date. Diff reviewed. No secrets or debug code.
- [ ] PR written with real test results. Reviewed.
- [ ] Backup taken and verified. Rollback plan recorded.
- [ ] Environment-specific config checked. Migrations compatible.
- [ ] Deployed through the approved method.
- [ ] Post-deployment verification done and recorded.
- [ ] DNS/SSL checked if touched. Email records untouched.
- [ ] Known issues documented.
