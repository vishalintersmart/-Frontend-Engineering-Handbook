# Universal Project Workflow & Delivery Standard

**Document type:** Reusable project execution and delivery standard  
**Applies to:** Websites, WordPress projects, React/Next.js applications, SaaS products, dashboards, portals, APIs and other software projects  
**Purpose:** Provide a consistent, traceable workflow from initial requirements through development, QA, client approval, deployment and post-launch support.

---

## 1. Core project delivery principles

Every project must be delivered through a controlled, evidence-based process.

- Understand and confirm requirements before implementation.
- Convert broad requests into clear scope, acceptance criteria and deliverables.
- Identify dependencies, risks and unknowns early.
- Work in small, reviewable increments.
- Preserve approved content, functionality and architecture unless a change is authorized.
- Keep project documentation and Graphify current.
- Use Git to track code changes and support recovery.
- Test continuously, not only at the end.
- Keep QA independent enough to challenge implementation assumptions.
- Obtain approval at agreed milestones.
- Deploy only after release gates are satisfied.
- Verify the live result after deployment.
- Record actual outcomes; never claim work or tests that were not completed.

---

## 2. Project lifecycle

Use the following lifecycle, adapting gates to the size and risk of the project.

| Phase | Main activity | Exit condition |
|---|---|---|
| 01. Discovery | Understand business, users and goals | Project purpose and stakeholders understood |
| 02. Requirements | Gather scope, rules and acceptance criteria | Requirements reviewed and approved |
| 03. Planning | Estimate, sequence and identify risks | Delivery plan and dependencies agreed |
| 04. Design | Research, UX, visual direction and prototype | Relevant design decisions approved |
| 05. Architecture | Choose stack, structure and integrations | Architecture and constraints documented |
| 06. Setup | Repository, environments, tooling and standards | Development baseline verified |
| 07. Development | Implement in controlled increments | Features meet acceptance criteria |
| 08. QA | Functional, visual, responsive, security and performance testing | Release defects resolved or accepted |
| 09. UAT | Owner/client validates business workflows | Acceptance recorded |
| 10. Deployment | Release using an approved procedure | Live deployment verified |
| 11. Post-launch | Monitor, support and hand over | Operational ownership established |

Do not skip a phase merely because the project is small. Scale the depth of the phase to the project's risk and complexity.

---

## 3. Discovery and project intake

Before estimating or coding, establish:

- Project name and business owner
- Business problem and desired outcome
- Target audience and user roles
- Main user journeys
- Project type and platform
- Required pages, features and integrations
- Existing systems and data sources
- Content and asset availability
- Hosting and deployment expectations
- Security, privacy and compliance constraints
- SEO, analytics and performance expectations
- Timeline, budget or delivery constraints
- Approval process and decision-makers
- Definition of success

### Discovery outputs

Create a concise discovery summary. Separate confirmed facts from assumptions and open questions.

Do not invent missing requirements. Record assumptions explicitly and request owner confirmation when they affect scope, architecture, security, cost or delivery.

---

## 4. Requirements and SRS

For projects that need formal requirements, create an SRS or equivalent requirements document.

### Recommended structure

1. Project overview
2. Business objectives
3. Scope and out-of-scope items
4. Stakeholders and user roles
5. Functional requirements
6. Non-functional requirements
7. Page and navigation inventory
8. User journeys and workflows
9. Data requirements and entities
10. API and integration requirements
11. Validation and business rules
12. Authentication and authorization
13. Security and privacy requirements
14. Responsive and accessibility requirements
15. SEO and performance requirements
16. Acceptance criteria
17. Assumptions, constraints and dependencies
18. Open questions and approvals

### Requirement quality

Each requirement should be:

- Unique or traceable by ID
- Clear and testable
- Atomic where practical
- Assigned a priority
- Linked to acceptance criteria
- Linked to affected pages, components, APIs or data
- Marked as proposed, approved, changed or rejected

Avoid vague requirements such as “make it modern,” “fast,” or “user friendly” without measurable or reviewable acceptance criteria.

### Requirements traceability

Maintain a simple traceability path:

`Requirement → Design → Component/API → Test case → Result → Approval`

A feature is not complete merely because its UI exists. It must satisfy the relevant business rules and acceptance criteria.

---

## 5. Scope management and change control

### Scope baseline

Once requirements are approved, identify the agreed scope and deliverables.

For every change request, record:

- Request and reason
- Requesting stakeholder
- Affected requirement or feature
- User/business impact
- Design and architecture impact
- Security/data impact
- Estimated effort and schedule impact
- Dependencies and risks
- Approval or rejection

Do not silently expand scope or implement ambiguous requests that materially affect architecture, data, security, user permissions or delivery commitments.

### Out-of-scope work

Record explicitly excluded features and assumptions. If a new request appears during development, assess it as a change rather than treating it as automatically included.

---

## 6. Planning and task breakdown

Break work into deliverable units.

A useful task should specify:

- Task ID/title
- Objective
- Related requirement
- Dependencies
- Relevant pages/components/files
- Acceptance criteria
- Test expectations
- Priority
- Owner/status where applicable

### Suggested priorities

Use the team's agreed system. If none exists:

- **Critical:** Blocks core operation, release or security.
- **High:** Major user journey or important requirement is broken.
- **Medium:** Significant but has a viable workaround.
- **Low:** Minor visual, usability or non-blocking issue.

Do not confuse task priority with bug severity. Record both when useful.

### Planning rules

- Identify critical-path dependencies.
- Separate implementation from review and QA effort.
- Include content, integration, migration and deployment work.
- Reserve time for regression and UAT.
- Identify owner decisions that can block progress.
- Do not promise dates based on unverified assumptions.

---

## 7. Design and architecture approval

Before substantial implementation:

- Review applicable UI/UX standards.
- Inspect existing brand assets and design systems.
- Research relevant references where required.
- Define information architecture and key user journeys.
- Define responsive behavior.
- Identify reusable components.
- Confirm stack, hosting and integration constraints.
- Identify data ownership and security boundaries.
- Record major design and architecture decisions.

For major projects, obtain approval for key screens, flows or a representative prototype before building the entire system.

Do not confuse visual approval with functional or technical approval. They are separate checkpoints.

---

## 8. Repository and environment setup

Before feature development:

- Confirm repository ownership and access.
- Confirm the correct branch and working tree.
- Establish `.gitignore` and environment configuration.
- Create `.env.example` with placeholders only.
- Establish secure secret storage.
- Configure local development.
- Configure staging and production environments as required.
- Confirm build, lint, test and validation commands.
- Establish code formatting and conventions.
- Configure CI checks where appropriate.
- Add project `CLAUDE.md`, applicable standards and project status.
- Initialize Graphify using its installed documented workflow.
- Verify required Claude Code skills and tools.

Never store passwords, PATs, private keys, API keys or other secrets in Markdown, Graphify or Git.

---

## 9. Development workflow

### Implementation sequence

For each feature:

1. Read its approved requirement and acceptance criteria.
2. Query Graphify for related pages, components, APIs, data models and dependencies.
3. Inspect existing implementation and conventions.
4. Identify edge cases, permissions and validation rules.
5. Plan the smallest maintainable implementation.
6. Implement the feature.
7. Run focused tests and static checks.
8. Review the diff and unintended side effects.
9. Update documentation and Graphify when meaningful project facts change.
10. Mark the task complete only after acceptance criteria are verified.

### Development discipline

- Follow the relevant technology standard.
- Use Ponytail for simplicity reviews when verified active.
- Reuse existing components and patterns where appropriate.
- Avoid unnecessary dependencies and abstractions.
- Do not change unrelated files or features.
- Do not use fake data as a substitute for required integration.
- Handle loading, empty, error and success states.
- Validate data at trust boundaries.
- Keep business logic out of purely presentational components where appropriate.
- Keep code readable, testable and maintainable.

### Vibe Coding discipline

AI-assisted generation does not remove engineering responsibility.

- Inspect generated code before accepting it.
- Verify imports, APIs, types and dependencies.
- Check that generated behavior matches the requirement.
- Review security and permissions.
- Test negative and boundary cases.
- Avoid accepting large generated changes without inspecting the diff.
- Do not allow an AI tool to invent completion status or test results.
- Keep the owner informed when assumptions or trade-offs materially affect the result.

---

## 10. Git and version control workflow

Adapt the exact branch strategy to the team's repository.

### General rules

- Check `git status` before making changes.
- Never overwrite or discard uncommitted work without approval.
- Use meaningful branch and commit names.
- Keep commits focused and reviewable.
- Do not commit secrets, build artifacts or local environment files unless explicitly required.
- Review diffs before committing.
- Run relevant checks before merging.
- Use pull/merge requests for review where the project workflow supports them.
- Record important release commits or tags.

### Example branch pattern

```text
main
├── develop
├── feature/<short-description>
├── fix/<short-description>
└── hotfix/<short-description>
```

This is an example, not a mandate. Use the repository's existing strategy rather than imposing a new one unnecessarily.

### Commit message examples

```text
feat: add employee leave request workflow
fix: correct half-day leave calculation
refactor: extract reusable navigation component
test: add form validation boundary cases
docs: update deployment instructions
```

Do not commit directly to a protected production branch if the repository requires review.

---

## 11. Code review

Review changes for:

- Requirement coverage
- Correctness and edge cases
- Security and authorization
- Data integrity
- Accessibility
- Responsive behavior
- Performance
- Error and loading states
- Maintainability and readability
- Reuse and consistency
- Unintended regressions
- Test coverage
- Documentation updates

Review the actual diff, not only the developer's summary.

A review should identify concrete findings with file/line references where possible. Distinguish blocking defects from suggestions.

---

## 12. QA planning and execution

QA must be planned from requirements, not improvised after development.

### Test planning

Identify applicable test types:

- Requirement/acceptance testing
- Functional testing
- Positive and negative testing
- Boundary and equivalence testing
- Form and field validation
- Role and permission testing
- Integration/API testing
- Database/data integrity testing
- Responsive testing
- Visual testing
- Accessibility testing
- Browser compatibility
- Security testing
- Performance testing
- Regression testing
- UAT

Use the dedicated Universal QA & Security Standard and the project-specific checklists.

### Test evidence

For each test, capture:

- Test ID
- Requirement or feature
- Preconditions/test data
- Steps
- Expected result
- Actual result
- Pass/fail/blocked status
- Environment and build
- Evidence where appropriate
- Defect reference

Do not mark unexecuted tests as passed.

---

## 13. Defect management

A useful bug report contains:

- Clear title
- Environment and build/version
- Affected page, route or feature
- Preconditions
- Reproduction steps
- Expected result
- Actual result
- Severity and priority
- Reproducibility
- Screenshot/video/log evidence
- Related requirement or test
- Retest status

### Defect lifecycle

Use the team's established workflow. A typical lifecycle is:

`New → Triaged → Assigned → In Progress → Fixed → Ready for Retest → Verified → Closed`

If a fix fails retest, reopen it with new evidence. Do not close a bug based only on a developer statement.

---

## 14. QA handover and release readiness

Before QA handover, the development team should provide:

- Scope/features ready for testing
- Build/commit identifier
- Environment URL
- Test accounts and role details through an approved secure channel
- Known limitations
- Configuration or integration dependencies
- Migration notes
- Relevant test data
- Smoke-test results
- Areas not yet tested

Never place passwords or tokens in a QA report or ordinary handover document.

### QA entry criteria

- Build is available and stable enough to test.
- Relevant requirements and acceptance criteria are accessible.
- Test environment and accounts are available.
- Dependencies are functioning or documented.
- Known blockers are declared.

### QA exit criteria

- Required test scope has been executed.
- Critical and high defects are resolved or explicitly accepted.
- Regression testing is completed for affected areas.
- Security and performance gates are satisfied where applicable.
- Remaining issues and risks are documented.
- Test results are traceable.

---

## 15. User acceptance testing (UAT)

UAT validates whether the delivered product supports the owner's or client's real business needs.

Prepare:

- UAT scope and scenarios
- Representative user roles
- Realistic, approved test data
- Environment and build details
- Acceptance criteria
- Feedback and defect recording process
- Approval record

Separate:

- Defect: behavior fails an approved requirement.
- Change request: behavior differs from the approved scope but a new behavior is requested.
- Usability feedback: workflow or presentation could be improved.
- Content correction: wording or data needs owner confirmation.

Record explicit approval, conditional approval or rejection. Do not infer acceptance from silence.

---

## 16. Deployment planning

Before deployment, confirm:

- Approved release scope
- Target environment and domain
- Release commit/build
- Environment variables and secret references
- Database migration plan
- File/media migration plan
- DNS/SSL/CDN dependencies where relevant
- Backup and rollback plan
- Maintenance window and stakeholder notification
- Smoke-test plan
- Monitoring/log access
- Owner approval

Do not deploy, alter DNS, change production credentials, run destructive migrations or overwrite production files without explicit authorization.

---

## 17. Deployment execution

Use the project's approved deployment procedure.

Typical sequence:

1. Confirm authorization and release scope.
2. Confirm backup/recovery readiness.
3. Confirm target branch and commit.
4. Build and validate release artifacts.
5. Apply approved configuration and migrations.
6. Deploy using the agreed method.
7. Clear or refresh relevant caches.
8. Verify HTTPS and domain routing.
9. Run critical smoke tests.
10. Verify logs, network requests and integrations.
11. Confirm SEO/indexing configuration.
12. Record release version, time and outcome.

Do not expose deployment secrets in terminal logs or screenshots.

---

## 18. Post-deployment verification

A successful deployment command does not prove the site is working.

Verify:

- Homepage and critical routes
- Navigation and internal links
- Main user journeys
- Authentication and role permissions
- Forms and notifications
- APIs and integrations
- Database-backed content
- Images, fonts and other assets
- Responsive layouts
- Console and network errors
- HTTPS and security headers
- Sitemap, robots.txt and canonical URLs
- Analytics and tracking where approved
- Performance on representative pages
- Error logs and availability

For WordPress, include relevant admin/editor checks and frontend content checks.

For applications, include the critical role-based workflows and API health checks.

---

## 19. Client handover

Provide a handover package appropriate to the project:

- Live URL and environment details
- Delivered scope and known exclusions
- Admin/editor access instructions through a secure channel
- Content management instructions
- Integration/service ownership
- Backup and recovery information
- Maintenance/update responsibilities
- Known limitations and outstanding items
- Relevant technical documentation
- QA/release summary
- Support contact and escalation process

Do not include raw passwords or tokens in the handover document or ordinary email. Share access using an approved secure method.

---

## 20. Post-launch support and maintenance

Define the support model:

- Warranty/defect correction period
- Support hours and escalation
- Monitoring and alert ownership
- Dependency and CMS updates
- Backup schedule and restore checks
- Security patch process
- Content update responsibilities
- Performance review cadence
- Incident response
- Change request process

Distinguish defects in the agreed scope from new features and enhancements.

---

## 21. Project documentation and Graphify

Use the Claude Code + Graphify Memory Standard.

Maintain the appropriate project records:

- `CLAUDE.md`
- `docs/PROJECT_STATUS.md`
- `docs/REQUIREMENTS.md`
- `docs/ARCHITECTURE.md`
- `docs/DESIGN_DECISIONS.md`
- `docs/TEST_PLAN.md`
- `docs/SECURITY_REVIEW.md`
- `docs/DEPLOYMENT_AND_ROLLBACK.md`
- `docs/RELEASE_NOTES.md`

Create only what is useful for the project.

Update Graphify when features, architecture, routes, components, APIs, data models, dependencies, bugs, tests or decisions materially change. Verify graph updates. Do not store secrets in project memory.

At session end, record the actual completed work, tests run, blockers and exact next action.

---

## 22. Project reporting

Use concise, factual status reports.

### Suggested status format

```markdown
# Project Update

## Completed
- ...

## In Progress
- ...

## QA / Verification
- Checks actually executed:
- Results:
- Evidence:

## Blockers / Risks
- ...

## Pending
- ...

## Next Action
- ...

## Build / Commit
- ...
```

### Reporting rules

- Distinguish completed, in progress, pending and blocked work.
- Do not report estimates as actual effort.
- Do not report tests as passed unless executed.
- Do not report a deployment as live until verified.
- State limitations and untested areas.
- Use exact URLs and build identifiers where useful.
- Keep the report understandable to technical and non-technical stakeholders.

---

## 23. Universal project gates

### Discovery gate

- [ ] Project purpose and stakeholders understood.
- [ ] Scope and exclusions recorded.
- [ ] User roles and journeys identified.
- [ ] Dependencies and constraints identified.
- [ ] Open questions recorded.

### Requirements gate

- [ ] Requirements are clear and testable.
- [ ] Acceptance criteria exist.
- [ ] Validation and business rules recorded.
- [ ] Security, accessibility and performance requirements included.
- [ ] Owner approval obtained where required.

### Design/architecture gate

- [ ] Design direction and references reviewed.
- [ ] Key workflows and responsive behavior considered.
- [ ] Architecture and integrations documented.
- [ ] Risks and major decisions recorded.

### Development gate

- [ ] Changes map to approved requirements.
- [ ] Code follows project standards.
- [ ] Relevant tests run.
- [ ] Diff reviewed.
- [ ] Documentation and Graphify updated where needed.

### QA gate

- [ ] Required test types executed.
- [ ] Critical workflows verified.
- [ ] Defects recorded and retested.
- [ ] Responsive/accessibility/security/performance checks completed as applicable.
- [ ] Evidence and limitations documented.

### UAT gate

- [ ] UAT scenarios completed.
- [ ] Feedback classified correctly.
- [ ] Acceptance or rejection recorded.

### Deployment gate

- [ ] Release approved.
- [ ] Backup and rollback ready.
- [ ] Configuration and secrets verified.
- [ ] Deployment completed.
- [ ] Post-deployment smoke tests passed.
- [ ] Live site and integrations verified.

### Handover gate

- [ ] Documentation delivered.
- [ ] Access shared securely.
- [ ] Ownership and support responsibilities clear.
- [ ] Known limitations and outstanding work disclosed.

---

## 24. Claude Code execution instructions

When asked to start or continue a project:

1. Read root `CLAUDE.md` and all applicable standards.
2. Read project status and query Graphify using its installed documented workflow.
3. Inspect requirements, supplied documents and existing repository.
4. Identify the current lifecycle phase.
5. Confirm scope, acceptance criteria and dependencies.
6. Check Git status and preserve existing work.
7. Verify required skills and tools before claiming they are active.
8. Propose the next smallest safe action.
9. Implement only within approved scope.
10. Test and inspect actual results.
11. Update requirements, project status and Graphify when facts change.
12. Provide a concise, factual handover.

For ambiguous or high-impact decisions involving scope, data, permissions, architecture, production configuration or destructive operations, stop and ask for approval.

**Core principle:** A project is not delivered when code is written. It is delivered when the agreed requirements are verified, accepted, safely deployed and properly handed over.
