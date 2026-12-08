# Universal Git, Deployment & DevOps Engineering Standard

**Document type:** Reusable source control, infrastructure and release standard  
**Applies to:** GitHub, GitLab, Vercel, cPanel, SSH, shared hosting, VPS, cloud hosting, WordPress, HTML, React, Next.js, PHP/Laravel and related services  
**Purpose:** Ensure changes are versioned, environments are controlled, deployments are repeatable, secrets remain protected and production can be recovered safely.

---

## 1. Core DevOps principles

- Version-control application source and deployment configuration where appropriate.
- Keep development, staging and production environments distinct.
- Make deployments repeatable and traceable to a commit or release.
- Protect credentials and production access.
- Prefer automation for repeatable, low-risk steps.
- Require review and approval for production-impacting changes.
- Back up before risky deployments and migrations.
- Maintain a tested rollback or recovery procedure.
- Verify the live application after deployment.
- Record actual deployment outcomes.
- Never claim a release succeeded solely because a command completed.

Do not introduce complex infrastructure or CI/CD tooling when a simpler, reliable workflow meets the project's needs.

---

## 2. Environment strategy

Define the purpose and configuration of each environment.

| Environment | Purpose | Data and access |
|---|---|---|
| Local development | Feature implementation and debugging | Synthetic/test data; developer access |
| Development/shared dev | Integration of in-progress work | Non-production data; controlled access |
| Staging/beta | Release candidate and UAT | Protected; production-like configuration with safe test integrations |
| Production | Live service | Real data; restricted access and monitoring |

### Environment rules

- Use separate credentials and configuration per environment.
- Do not use production secrets in local development.
- Avoid copying production personal data into staging.
- Use sandbox/test modes for payments, email, SMS and third-party services.
- Protect private staging sites with authentication where appropriate.
- Ensure staging is not accidentally indexed.
- Confirm production settings before release.
- Keep environment differences documented.

Do not assume that a `.env` file or hosting panel automatically makes environments safely isolated.

---

## 3. Git repository setup

### Repository baseline

- Use the approved GitHub or GitLab repository.
- Confirm repository ownership and access.
- Add a suitable `.gitignore`.
- Add a concise `README.md`.
- Add `.env.example` with placeholder values only.
- Define the branch and review strategy.
- Configure protected branches where supported.
- Configure required checks for important repositories.
- Keep project standards and documentation versioned where appropriate.
- Avoid committing generated build output unless the deployment model requires it.

### Never commit

- `.env` files containing real values
- Passwords, PATs, API keys or private keys
- SSH private keys
- Database dumps containing real personal data
- Session cookies or tokens
- Production logs with sensitive information
- Unapproved customer uploads or private assets
- Local machine configuration that is not part of the project

If a secret is committed, treat it as exposed: revoke/rotate it, review access, and address repository history exposure. Deleting the latest copy does not invalidate a leaked credential.

---

## 4. Branching strategy

Use the repository's existing strategy unless there is a clear reason to change it.

A common model:

```text
main
├── develop
├── feature/<short-description>
├── fix/<short-description>
└── hotfix/<short-description>
```

For smaller projects, a simpler protected `main` plus short-lived feature branches may be more suitable.

### Branch rules

- Keep branches focused on one feature, fix or change.
- Pull the latest target branch before starting where appropriate.
- Avoid long-lived branches that drift significantly.
- Resolve conflicts deliberately.
- Do not force-push shared branches without coordination.
- Protect production branches from unreviewed direct pushes where possible.
- Require review and checks according to project risk.

### Branch naming examples

```text
feature/employee-dashboard
feature/contact-form-api
fix/mobile-navigation-overflow
fix/leave-balance-calculation
hotfix/production-login-error
```

---

## 5. Commit standards

Use clear, meaningful commit messages.

Examples:

```text
feat: add employee leave request workflow
fix: correct half-day leave calculation
refactor: extract reusable navigation component
test: add form validation boundary cases
docs: update deployment instructions
perf: optimize homepage image loading
chore: update dependencies
```

### Commit rules

- Commit related changes together.
- Avoid huge commits mixing unrelated work.
- Review the diff before committing.
- Do not commit temporary debug code.
- Do not commit secrets or local environment files.
- Run relevant checks before committing.
- Do not rewrite shared history without approval.
- Keep commits traceable to a task or requirement where possible.

---

## 6. Pull requests and merge reviews

A pull/merge request should include:

- Purpose and summary
- Related requirement/task/issue
- Important implementation decisions
- Screenshots or recordings for UI changes where useful
- Tests actually run and their results
- Migration/configuration implications
- Security/performance considerations
- Known limitations

Reviewers should inspect:

- Correctness and scope
- Security and permissions
- Data integrity and migrations
- Accessibility and responsive behavior
- Performance impact
- Tests and failure paths
- Secrets and configuration
- Documentation and Graphify updates

Do not approve based only on the author's summary. Inspect the actual diff and required checks.

---

## 7. CI/CD pipeline principles

Use CI/CD when repeatability, quality gates or deployment frequency justify it.

A typical pipeline may include:

1. Checkout repository
2. Install dependencies using the lockfile
3. Static analysis and formatting checks
4. Linting
5. Unit tests
6. Integration/API tests where configured
7. Build
8. Dependency/security checks
9. Artifact creation
10. Staging deployment
11. Smoke tests
12. Approval gate
13. Production deployment
14. Post-deployment verification

### Pipeline rules

- Fail the pipeline when mandatory checks fail.
- Do not silently skip failed tests.
- Use pinned/locked dependencies.
- Protect CI variables and deployment secrets.
- Use least-privilege CI credentials.
- Separate staging and production deployment permissions.
- Avoid exposing secrets in job logs.
- Restrict deployment to approved branches/tags.
- Record build and release identifiers.
- Keep pipeline steps understandable and maintainable.

Do not add a CI pipeline that merely runs commands without providing meaningful quality or deployment assurance.

---

## 8. Build and artifact management

- Build from a known commit.
- Use the repository lockfile.
- Record runtime and toolchain versions where relevant.
- Keep build output reproducible where practical.
- Do not edit generated files manually unless the project specifically requires it.
- Verify environment-specific configuration.
- Keep source maps and debug artifacts private or disabled in production where appropriate.
- Store release artifacts in an approved location.
- Record the artifact/commit deployed to each environment.

Never build one version and deploy a different, untracked folder without documenting the process.

---

## 9. Secret and credential management

**Never store raw secrets in Git, Markdown, Graphify, README files, screenshots or CI logs.**

Examples include:

- GitHub/GitLab PATs
- cPanel and hosting passwords
- SSH private keys
- Database credentials
- SMTP passwords/app passwords
- API keys
- Cloud access keys
- Supabase service-role keys
- Production admin credentials

### Approved practices

- Use a password manager or approved secret manager.
- Use CI/CD protected variables for deployment secrets.
- Use local `.env` files excluded from Git.
- Maintain `.env.example` with placeholders only.
- Use short-lived and scoped tokens where supported.
- Rotate credentials when access changes or exposure is suspected.
- Limit deployment accounts to the required directories and actions.
- Use separate credentials for staging and production.
- Redact secrets from logs and support reports.

A public frontend environment variable is not secret. Anything included in browser JavaScript or HTML can be inspected by users.

---

## 10. GitHub and GitLab access

- Use individual accounts rather than shared personal logins.
- Enable MFA where supported.
- Grant the minimum repository permissions needed.
- Use scoped tokens with expiry where available.
- Do not use a broad personal access token for automation if a narrower deploy key or service identity is available.
- Store tokens only in approved secure storage.
- Revoke access when a person or integration no longer needs it.
- Review repository collaborators and deploy keys periodically.
- Protect default and release branches.
- Avoid embedding PATs in remote URLs, shell history or scripts.

Do not ask Claude Code to write a PAT into project Markdown or Graphify. Use the platform's secure authentication or credential helper.

---

## 11. SSH and server access

- Prefer SSH key authentication over password authentication where supported.
- Keep private keys outside the repository.
- Protect private keys with appropriate local permissions and passphrases.
- Use separate keys or identities for different environments where practical.
- Verify host identity and SSH host keys.
- Restrict server accounts and filesystem permissions.
- Avoid routine root login; use least-privilege accounts and approved privilege escalation.
- Disable unused services and access paths where authorized.
- Keep server packages and runtime components maintained.
- Record non-secret connection references in access documentation.
- Do not expose SSH credentials in commands, screenshots or logs.

Never run destructive server commands without confirming the target path, environment and recovery plan.

---

## 12. cPanel and shared hosting deployment

Shared hosting has constraints that must be understood before deployment.

### Pre-deployment discovery

Confirm:

- Correct cPanel account and domain
- Document root
- Addon/subdomain mapping
- PHP version and required extensions
- Database engine/version
- SSH access availability
- Composer/Node support if required
- File and directory permissions
- SSL status
- Cron job requirements
- Backup and restore capability
- Existing site files and deployment process

### Deployment precautions

- Inspect the target directory before uploading or deleting.
- Confirm whether the domain points to the intended document root.
- Keep application source and public web root separated where the architecture permits.
- Protect `.env`, configuration, backups, logs and private files from public access.
- Do not expose `.git`, source archives, SQL dumps or debug files.
- Avoid `777` permissions.
- Preserve existing user uploads and required configuration.
- Use a release folder or backup where practical.
- Do not overwrite the live site before the new build is validated.
- Verify file ownership and permissions after upload.

### WordPress on cPanel

- Back up files and database before risky changes.
- Confirm WordPress URL and site URL.
- Verify PHP and plugin/theme compatibility.
- Avoid uploading development-only files.
- Protect `wp-config.php` and backups.
- Verify permalinks, uploads, admin login, forms and SMTP after deployment.
- Clear relevant caches and verify frontend output.

---

## 13. Vercel and managed frontend hosting

For Vercel or comparable managed hosting:

- Connect the correct repository and project.
- Confirm the production branch.
- Set build command, output directory and framework configuration correctly.
- Configure environment variables separately for development, preview and production.
- Verify server-only secrets are not exposed to client bundles.
- Review preview deployment access and indexing.
- Confirm custom domains and DNS.
- Verify HTTPS and redirects.
- Review build logs and runtime logs.
- Test serverless/function limits and runtime compatibility.
- Confirm caching and ISR behavior where applicable.
- Verify production deployment against the exact commit.

Do not assume that a successful preview deployment means the production environment variables and domain configuration are correct.

---

## 14. WordPress deployment and release

- Use a controlled source/theme/plugin deployment process.
- Avoid editing WordPress core.
- Avoid replacing the entire `wp-content` directory when it contains existing uploads or client-managed content.
- Back up the database and files.
- Keep staging and production database credentials separate.
- Review plugin/theme updates in staging.
- Plan URL and serialized-data migration carefully.
- Use a safe search/replace method for domain changes.
- Verify media URLs and internal links.
- Flush rewrite rules only when needed.
- Clear page/object/CDN caches as appropriate.
- Verify admin and editor access.
- Test critical forms, SMTP, CAPTCHA and integrations.
- Confirm production robots, sitemap and canonical behavior.

Never copy a staging database over production without an explicit approved data migration plan. This can destroy live content and user data.

---

## 15. Database deployment and migrations

Before applying schema or data changes:

- Inspect the migration and affected tables.
- Confirm the target database/environment.
- Review data-loss and compatibility risks.
- Confirm backup and restoration readiness.
- Test on a representative non-production database.
- Obtain explicit approval for destructive production changes.
- Apply migrations in the documented order.
- Verify schema and application behavior after migration.
- Record migration version and outcome.

Avoid manual production SQL changes unless the owner approves and the change is documented and recoverable.

---

## 16. Deployment strategies

Choose a strategy appropriate to hosting and application complexity.

### Direct deployment

Suitable for simple static sites or controlled shared-hosting projects, provided backups and verification are in place.

### Rolling deployment

Replace instances gradually when infrastructure supports multiple healthy instances.

### Blue-green deployment

Maintain separate active and candidate environments, then switch traffic after verification.

### Canary deployment

Release to a limited portion of traffic and observe behavior before wider rollout.

Do not implement advanced deployment patterns on infrastructure that cannot support them reliably.

---

## 17. Backup and recovery

Define:

- What is backed up (database, uploads, source, configuration, object storage)
- Backup frequency
- Retention period
- Storage location and access controls
- Encryption requirements
- Recovery point objective (RPO)
- Recovery time objective (RTO)
- Restore procedure
- Responsible owner

### Rules

- Backups must be protected from public access.
- Keep backups separate from the production failure domain where practical.
- Do not assume a backup succeeded without checking its result.
- Test restoration according to project risk.
- Back up before risky releases and migrations.
- Do not store production database dumps in a public repository.
- Define what happens to uploads created after a backup.
- Record recovery limitations.

A backup that has never been restored or validated may not be a reliable recovery plan.

---

## 18. Rollback and release recovery

Every production release should have a recovery approach proportionate to risk.

Document:

- Release identifier and commit
- Previous known-good version
- Database migration compatibility
- File/media changes
- Configuration changes
- Cache implications
- Rollback steps
- Data-loss risks
- Verification steps
- Approval owner

Do not blindly revert a code release if the database schema or data has changed incompatibly. Plan forward fixes or safe migrations where rollback is not possible.

---

## 19. DNS, domains and SSL

Before changing domain or DNS configuration:

- Confirm domain ownership and authorization.
- Record current DNS records.
- Identify email-related records (MX, SPF, DKIM, DMARC).
- Identify CDN/proxy dependencies.
- Confirm intended A/AAAA/CNAME records.
- Understand propagation and TTL.
- Verify the target server/hosting configuration.
- Confirm SSL certificate coverage and renewal.
- Plan rollback to previous records if needed.

Do not change MX, SPF, DKIM or DMARC records as a side effect of a website deployment without explicit approval. This can disrupt email delivery.

After changes, verify:

- Preferred hostname
- HTTP-to-HTTPS redirect
- Certificate validity
- No redirect loops
- Correct site content
- No mixed content
- Email DNS records remain correct where relevant

---

## 20. Monitoring and post-deployment verification

After every production deployment, verify the actual live system.

### Application

- Homepage and critical routes load.
- Main workflows work.
- Authentication and role permissions work.
- Forms submit correctly.
- APIs and integrations respond.
- Images, fonts and assets load.
- No critical console or network errors.
- No unexpected 404/500 responses.

### Infrastructure

- DNS resolves correctly.
- HTTPS certificate is valid.
- Required response headers are present.
- Logs show no new critical errors.
- Health checks pass where configured.
- Resource usage is acceptable.
- Backups and scheduled jobs remain operational.

### SEO and performance

- Production pages have intended indexing directives.
- Staging restrictions are not accidentally retained.
- Sitemap and canonical URLs are correct.
- Performance is measured on representative pages.
- Caching behaves as expected.

Record the tested URL, commit/release and verification results.

---

## 21. Hotfix and emergency release workflow

For urgent production issues:

1. Confirm incident impact and affected service.
2. Identify the last known-good release.
3. Reproduce or establish the failure safely.
4. Create a focused hotfix from the approved production baseline.
5. Avoid unrelated refactors.
6. Run targeted tests and critical regression checks.
7. Obtain required emergency approval.
8. Deploy using the authorized process.
9. Verify the live fix.
10. Monitor for recurrence.
11. Record the incident, root cause and follow-up work.
12. Update project status and Graphify.

Urgency does not justify exposing secrets, skipping all verification or making uncontrolled destructive changes.

---

## 22. Deployment documentation

Maintain relevant project records:

- `DEPLOYMENT_AND_ROLLBACK.md`
- `ENVIRONMENT_SETUP.md`
- `ACCESS_AND_ENVIRONMENT.md`
- `RELEASE_NOTES.md`
- `BACKUP_AND_RECOVERY.md`
- CI/CD workflow documentation

Document:

- Environment purpose
- Build and deployment commands
- Runtime versions
- Required environment variable names (not values)
- Secret storage references
- Domain and hosting references
- Database migration process
- Cache handling
- Smoke tests
- Rollback steps
- Known deployment constraints

Never store raw passwords, tokens, private keys or other secrets in these documents or Graphify.

---

## 23. Release checklist

### Source control

- [ ] Correct repository and branch confirmed.
- [ ] Working tree and diff reviewed.
- [ ] Required reviews completed.
- [ ] Tests and build checks passed.
- [ ] No secrets or private data committed.
- [ ] Release commit/tag recorded where appropriate.

### Environment

- [ ] Target environment confirmed.
- [ ] Environment variables verified securely.
- [ ] Runtime and dependencies compatible.
- [ ] Staging and production configuration separated.
- [ ] Access permissions appropriate.

### Backup and migration

- [ ] Backup completed and verified.
- [ ] Migration reviewed and tested.
- [ ] Destructive operations approved.
- [ ] Rollback/recovery plan ready.

### Deployment

- [ ] Correct artifact/commit deployed.
- [ ] Deployment logs reviewed.
- [ ] File permissions and paths verified.
- [ ] HTTPS and domain routing verified.
- [ ] Caches handled correctly.

### Post-deployment

- [ ] Critical routes and workflows smoke-tested.
- [ ] Authentication and permissions checked.
- [ ] Forms and integrations checked.
- [ ] Console, network and server logs reviewed.
- [ ] SEO indexing settings checked.
- [ ] Performance checked where required.
- [ ] Release status and evidence recorded.

---

## 24. Claude Code execution instructions

When asked to configure Git, deploy or change infrastructure:

1. Read root `CLAUDE.md`, project status and applicable development, backend, security, QA and workflow standards.
2. Query Graphify for repository, environment, hosting, deployment and integration context.
3. Inspect Git status, current branch, remotes and relevant configuration.
4. Identify the exact target environment and deployment scope.
5. Verify required tools and installed skills using their actual documentation.
6. Inspect commands and scripts before running them.
7. Protect uncommitted work and secrets.
8. Prepare backup and rollback steps for risky changes.
9. Request explicit approval before production-impacting or destructive actions.
10. Execute only the approved steps.
11. Verify the actual deployment and live behavior.
12. Update deployment documentation, project status and Graphify with verified results.

### Mandatory stop conditions

Stop and ask for approval before:

- Production deployment when approval is required
- DNS, domain, firewall or SSL changes
- Deleting or overwriting production files
- Destructive database migrations or data changes
- Replacing live WordPress databases or uploads
- Changing production credentials or access policies
- Running unreviewed remote shell commands with destructive effects
- Disabling security, backups, monitoring or staging protections

Do not paste secrets into terminal commands where they may be recorded in shell history or logs. Use approved secure mechanisms.

Never claim deployment, backup, rollback, DNS, SSL or smoke-test success without verifying the actual result.

---

## 25. Definition of done

A deployment or DevOps task is complete only when:

- Source changes are traceable to an approved commit.
- Environment and release target are correct.
- Secrets are protected.
- Required reviews and tests are complete.
- Backup and rollback implications are understood.
- Deployment is executed through the approved method.
- The live application is verified.
- Monitoring and operational ownership are clear.
- Documentation and Graphify reflect the verified state.
- The owner receives an accurate release report.

**Core principle:** Every release must be traceable, controlled, recoverable and verified in the environment where users actually access it.
