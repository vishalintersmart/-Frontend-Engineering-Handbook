# Claude Code + Graphify Memory & Session Recovery Standard

**Document type:** Reusable operating standard for Claude Code  
**Applies to:** All projects developed with Claude Code, including HTML, WordPress, React, Next.js, Laravel/PHP and other approved stacks  
**Related standards:** Documents 01–04 and any project-specific standards  
**Status:** Mandatory baseline. Follow the installed versions and documented workflows of Claude Code, Graphify and project skills.

---

## 1. Purpose

This standard defines how Claude Code must preserve project context across sessions without repeatedly reading huge instruction files or relying on chat history.

The goal is that a fresh Claude Code session can quickly understand:

- What the project is
- What has been built
- How the codebase is structured
- Which requirements and decisions are approved
- Which features are complete or incomplete
- Which bugs and blockers remain
- Which tools, skills and integrations are used
- What the next correct action should be

**Source code remains the source of truth for implementation.** Graphify is a navigable knowledge layer. Concise Markdown documents hold authoritative project decisions, current status and operating instructions. Chat history is not the project's only memory.

---

## 2. The project memory architecture

Use a layered system. Do not put the entire project history into one enormous `CLAUDE.md`.

### Layer 1 — User-level Claude Code instructions

Use the supported Claude Code user-level configuration for preferences that apply across projects.

Examples of suitable global instructions:

- Prefer concise, maintainable implementations.
- Verify installed skills before claiming to use them.
- Keep secrets out of source control and documentation.
- Use Ponytail for simplicity reviews when installed and configured.
- Follow the current project's `CLAUDE.md` and relevant project standards.

Do not put project-specific requirements, credentials or long project histories into global instructions.

### Layer 2 — Project root `CLAUDE.md`

Keep this file short and operational. It should tell Claude what to read, what to verify and what not to do.

Recommended contents:

- Project purpose in a few lines
- Link/path to the master standards
- Mandatory session-start procedure
- Graphify location and documented commands
- Ponytail activation/verification procedure
- Critical architecture constraints
- Secret-handling warning
- Session-end update procedure

Do not copy entire QA checklists, long SRS documents or all historical decisions into `CLAUDE.md`. Point to the canonical files.

### Layer 3 — Project documentation

Keep authoritative, human-readable project information in focused Markdown files under `docs/`.

Examples:

- `PROJECT_STATUS.md` — current state and next actions
- `REQUIREMENTS.md` — approved scope and acceptance criteria
- `ARCHITECTURE.md` — technical architecture and important boundaries
- `DESIGN_DECISIONS.md` — approved visual/product decisions
- `API_CONTRACTS.md` — endpoints and data contracts
- `DATA_MODEL.md` — entities and relationships
- `SECURITY_REVIEW.md` — findings and accepted risks
- `TEST_PLAN.md` — test scope and status
- `DEPLOYMENT_AND_ROLLBACK.md` — deployment and recovery procedure

Create only documents that have useful, current content. Do not generate empty documentation merely to satisfy a template.

### Layer 4 — Graphify knowledge graph

Use Graphify for relationships and fast navigation across project knowledge.

The graph should help Claude discover:

- Pages/routes and their components
- Components and their dependencies
- Features and requirements
- Forms and validation rules
- APIs and data models
- Roles and permissions
- Integrations and services
- Design decisions and references
- Bugs, fixes and tests
- Files that implement each feature
- Dependencies and architecture relationships
- Pending work and blockers

Use the installed Graphify skill's documented graph format, commands and update workflow. Do not invent commands or assume that a graph was updated successfully.

### Layer 5 — Source code and tests

The repository is the implementation truth.

When Graphify or a Markdown note says a feature exists:

1. Navigate to the referenced files.
2. Inspect the current implementation.
3. Check the current tests and runtime behavior where relevant.
4. Correct stale documentation if source code has changed.

Never blindly trust a stale graph node or old status note over the current repository.

---

## 3. Canonical project folder structure

Adapt this to project size and existing conventions:

```text
project/
├── CLAUDE.md
├── README.md
├── .gitignore
├── .env.example
├── docs/
│   ├── PROJECT_STATUS.md
│   ├── REQUIREMENTS.md
│   ├── ARCHITECTURE.md
│   ├── DESIGN_DECISIONS.md
│   ├── API_CONTRACTS.md
│   ├── DATA_MODEL.md
│   ├── SECURITY_REVIEW.md
│   ├── TEST_PLAN.md
│   ├── DEPLOYMENT_AND_ROLLBACK.md
│   ├── ACCESS_AND_ENVIRONMENT.md
│   ├── reference/
│   │   ├── HTML_MASTER_QA_CHECKLIST.md
│   │   └── FIELD_VALIDATION_CHECKLIST.md
│   └── QA_REPORTS/
├── graphify/                 # Use the installed Graphify output convention
│   └── ...
└── src/                      # Or app/, public/, wp-content/, etc.
```

Important:

- Follow the actual Graphify skill's output location. Do not relocate or rename its files if that breaks its workflow.
- Keep generated graph data, indexes and caches out of Git if the tool's documentation recommends that. If graph artifacts are committed, confirm they contain no secrets or private data.
- Keep local environment files out of Git.
- Never commit passwords, tokens, private keys, PATs, cookies or credential exports.

---

## 4. Session-start protocol — mandatory every time

At the beginning of **every new Claude Code session**, follow this sequence.

### Step 1 — Establish repository context

- Confirm the current working directory and repository.
- Inspect Git branch and working tree status.
- Do not overwrite uncommitted user work.
- Read the root `CLAUDE.md`.
- Identify the applicable project standards.

### Step 2 — Recover current state

Read, in this order:

1. `docs/PROJECT_STATUS.md`
2. Graphify's documented entry point, summary or query workflow
3. Relevant sections of `REQUIREMENTS.md`
4. Relevant architecture/design/API/security documents for the task
5. Only the source files related to the current task

Do not read every project file or every historical note by default. Use Graphify to identify relevant files, then inspect those files.

### Step 3 — Verify skills and tools

- Verify Ponytail is installed and active.
- If not active, use the supported activation method before implementation.
- Verify Graphify is available and its graph can be read.
- Verify Impeccable when design work is required.
- Verify `security-audit` when project setup, security-sensitive work or a security review is required.
- Verify the other relevant tools/skills for the requested task.
- Report unavailable tools honestly and state the fallback.

Do not assume a skill is active because its name appears in a Markdown file. Verify it using the installed tool's supported mechanism.

### Step 4 — Confirm task context

Before coding, identify:

- Current requested task
- Related requirement/acceptance criteria
- Relevant routes, components, APIs and data
- Existing implementation and reusable patterns
- Dependencies and risks
- Tests that should be run
- Whether a design or architecture decision requires owner approval

### Step 5 — Give a concise session briefing

When useful, summarize:

- Current project status
- What the relevant graph/source confirms
- The next task
- Any blocker or missing decision
- Whether Ponytail and required skills were verified

Do not repeat a large project history unless the owner asks for it.

---

## 5. Ponytail — persistent activation and verification

Ponytail is the required simplicity discipline for implementation and code review.

### Required behavior

- Check whether the Ponytail skill/plugin is installed.
- Read its current instructions.
- Determine the supported activation mechanism for the installed version.
- Configure persistent project or user-level activation where supported.
- Verify it at the beginning of each session.
- Apply the documented Ponytail workflow before significant implementation and after meaningful changes.
- Use it to challenge unnecessary features, dependencies, abstractions, components and duplicated code.
- Preserve security, accessibility, tests, validation and maintainability.

### Do not fake activation

If Ponytail is missing, disabled or unavailable:

1. State that it is not active.
2. Explain what is required to install or enable it.
3. Do not claim that a Ponytail review was performed.
4. If the owner authorizes continuing, use a clearly labeled manual simplicity review as a temporary fallback.

Do not invent a `/ponytail` command or configuration key. Use the actual installed skill's documentation.

---

## 6. Graphify — initial creation and ongoing maintenance

### Initial project graph

After requirements and repository inspection:

1. Read the installed Graphify skill instructions.
2. Identify its supported input/output format and commands.
3. Analyze the project using the documented workflow.
4. Create the initial graph.
5. Verify that the graph contains meaningful project entities and relationships.
6. Record the graph's location and supported update/query procedure in `CLAUDE.md`.
7. Add a concise graph status and last-verified date to project status documentation.

### Graph content

Capture meaningful relationships such as:

- Requirement → implemented by component/file
- Page/route → uses layout and components
- Form → contains fields and validation rules
- Frontend feature → calls API endpoint
- API endpoint → uses service/database entity
- Role → permitted/denied actions
- Design decision → affects component/page
- Bug → affects feature/file
- Test → verifies requirement/feature
- Feature → depends on integration/library
- Deployment environment → uses configuration (never secret values)

Prefer explicit relationships over disconnected keyword lists.

### When to update

Update Graphify whenever a meaningful change occurs, including:

- Feature added, changed or removed
- Page/route or component added, changed or removed
- API contract or database schema changed
- New integration or dependency introduced
- Authentication/authorization behavior changed
- Security issue discovered or fixed
- Important bug fixed
- Architecture or design decision approved
- Deployment or environment behavior changed
- Test coverage or release status materially changed

Do not update the graph for every trivial whitespace or typo edit unless it changes a meaningful fact.

### Update procedure

1. Inspect the actual code diff.
2. Identify which graph entities and relationships changed.
3. Run the documented incremental Graphify update, if supported.
4. Verify that the relevant nodes/relationships are present and obsolete facts are corrected.
5. Update project status and related documents.
6. Record what was updated.

Do not regenerate the whole graph unnecessarily if incremental updating is supported. Do not claim an update succeeded without checking the result.

---

## 7. Project status file — the handover source

Keep `docs/PROJECT_STATUS.md` concise and current.

Recommended structure:

```markdown
# Project Status

## Project
- Name:
- Purpose:
- Stack:
- Repository:
- Current environment:

## Current Phase
- Requirements / Design / Development / QA / Deployment / Maintenance

## Overall Status
- Not started / In progress / Blocked / Ready for QA / Approved

## Completed
- [x] Feature or milestone
- Date or commit reference where useful

## In Progress
- [ ] Current task
- Relevant files/components

## Pending
- [ ] Next task
- [ ] Remaining requirement

## Bugs / Blockers
- Issue:
- Impact:
- Current owner/status:

## Important Decisions
- Decision:
- Rationale:
- Date/reference:

## Tests
- Commands/checks actually run:
- Results:
- Not tested / blocked:

## Next Session — Exact Starting Point
1. Read ...
2. Inspect ...
3. Continue ...
4. Verify ...

## Memory / Graph
- Graph location:
- Last verified:
- Last meaningful update:
```

Do not turn this file into a transcript. Keep historical details in the relevant issue tracker or dated reports, and retain only what helps the next session continue correctly.

---

## 8. Requirements and decision memory

### Requirements

Keep approved requirements in a canonical document or linked source. Each meaningful requirement should have:

- Stable ID
- Description
- Priority
- Acceptance criteria
- Related route/component/API
- Status
- Test reference

Do not rewrite the owner's requirement based on an assumption. If requirements conflict, record the conflict and ask for a decision.

### Decisions

Record important decisions in `DESIGN_DECISIONS.md` or `ARCHITECTURE.md`:

- Decision and date
- Context/problem
- Options considered
- Selected approach
- Reason
- Consequences/trade-offs
- Related files/features

If a decision is superseded, mark the old decision as superseded and link to the replacement. Do not leave two contradictory decisions appearing current.

### Avoid duplicate memory

- One canonical location per important fact.
- Link to the canonical document rather than copying entire sections into multiple files.
- Use Graphify for relationships and navigation.
- Use project status for current work.
- Use requirements documents for approved scope.
- Use source code for actual implementation.
- Use QA reports for executed test evidence.

---

## 9. Credentials, secrets and private information

**Never store raw credentials in Markdown, Graphify, `CLAUDE.md`, source code or Git.**

This includes:

- cPanel passwords
- SSH passwords and private keys
- GitHub PATs and other access tokens
- Database passwords
- SMTP credentials/app passwords
- API keys and service-role keys
- Session cookies and recovery codes
- Production admin credentials

### Approved handling

- Use a password manager, secret manager or approved secure credential store.
- For local development, use a `.env` file excluded from Git.
- Keep `.env.example` limited to variable names and placeholders.
- Use short-lived/scoped credentials with minimum required permissions.
- Never print secret values in logs, terminal output, reports or screenshots.
- Never put secret values into Graphify prompts or graph nodes.
- Never upload credentials to external services or AI tools unless the owner has explicitly approved the service and the handling is appropriate.
- If a secret is exposed, advise the owner to revoke/rotate it.

### Non-secret access reference

`docs/ACCESS_AND_ENVIRONMENT.md` may record:

- Service name
- Environment (local/staging/production)
- Repository or host identifier if non-sensitive
- Account/permission owner
- Secret variable name
- Secure storage location/reference
- Access procedure
- Rotation/expiry notes

It must not contain the secret itself.

If a user shares credentials in a chat, do not copy them into project memory. Explain the safer storage method.

---

## 10. Context efficiency — avoid wasting tokens

The goal is not to make Claude read less at the cost of missing important facts. The goal is to retrieve the right context.

- Keep root `CLAUDE.md` short.
- Read the project status and Graphify summary first.
- Query Graphify for the current feature and its dependencies.
- Read only relevant requirements, decisions and source files.
- Expand to adjacent components or files when dependencies require it.
- Read the full canonical checklist when performing the corresponding QA phase.
- Do not repeatedly load unrelated project history.
- Do not paste entire Graphify exports into every session.
- Do not store duplicated chat transcripts as memory.
- Summarize long completed work into decisions, current state and next actions.
- Preserve exact acceptance criteria and security requirements; never compress them into vague summaries.

For high-risk work (authentication, payments, permissions, data migrations, security, deployment), retrieve more context and inspect the full relevant implementation. Token efficiency must never override correctness or safety.

---

## 11. Session-end and handover protocol

Before ending a session, switching projects or handing work to another session:

### A. Inspect actual changes

- Check Git status and diff.
- Identify changed files and features.
- Confirm which tasks are complete and which are partial.
- Run relevant tests and record actual outcomes.
- Identify uncommitted changes and do not discard them.

### B. Update Graphify

- Update affected entities and relationships.
- Record new features, files, APIs, data models and dependencies.
- Update decisions where the approved architecture changed.
- Record bug/fix/test relationships.
- Verify the graph update.

### C. Update project documentation

- Update `PROJECT_STATUS.md`.
- Update requirements/architecture/design/API/data/security/test/deployment documents where materially changed.
- Record actual test results.
- Record unresolved issues and owner decisions.
- Keep credentials out of every document.

### D. Leave exact next steps

The next session must know:

- What to open first
- Which feature or defect to continue
- Which files are relevant
- What is already complete
- What remains
- What tests to run
- What must not be changed
- Whether owner approval is required

### E. Report honestly

Provide a concise handover summary. Do not claim Graphify, tests, builds, audits or commits were completed unless they were verified.

---

## 12. Recovery when memory is incomplete or inconsistent

If Graphify, project status and source code disagree:

1. Treat current source code and executed behavior as implementation evidence.
2. Treat approved requirements and recorded owner decisions as the scope authority.
3. Identify which documentation is stale.
4. Do not guess which conflicting requirement is correct.
5. Ask the owner if the conflict affects scope, security, data or user-visible behavior.
6. Correct the canonical document and graph after the decision.
7. Record the reason for the correction.

If the graph is missing or unreadable:

- Do not pretend project context was recovered.
- Inspect `CLAUDE.md`, project status and relevant documentation.
- Inspect the repository to reconstruct the current state.
- Rebuild or repair Graphify using the installed skill's documented process.
- Record what could not be recovered.
- Ask the owner only for information that cannot be established from files or source.

If project files are missing, do not invent them. Report the missing file and request it when required.

---

## 13. Multi-project handling

The owner works across multiple projects and technologies. Keep project knowledge isolated.

- Each repository must have its own project `CLAUDE.md`, Graphify graph and project status.
- Do not mix client names, credentials, requirements, assets or decisions between projects.
- Use global instructions only for genuinely universal preferences.
- Keep reusable standards in a shared standards location or copy/version them into projects according to the owner's workflow.
- Record the applicable standard version in each project.
- When a standard changes, identify which active projects need the update.
- Never assume a project uses the same backend, hosting, plugins, libraries or deployment workflow as another project.

---

## 14. New project initialization checklist

For every new project:

- [ ] Confirm repository and working directory.
- [ ] Review requirements and supporting documents.
- [ ] Identify project type and applicable standards.
- [ ] Create a concise root `CLAUDE.md`.
- [ ] Verify Ponytail installation and session activation.
- [ ] Verify Graphify and read its installed instructions.
- [ ] Create and verify the initial project graph.
- [ ] Verify Impeccable for design work.
- [ ] Verify security-audit for security work.
- [ ] Check relevant framework/design/testing skills.
- [ ] Create `docs/PROJECT_STATUS.md`.
- [ ] Create requirements and architecture documents as needed.
- [ ] Establish `.gitignore` and `.env.example`.
- [ ] Establish secure secret storage before credentials are used.
- [ ] Record design references and approved decisions.
- [ ] Define acceptance criteria and initial QA plan.
- [ ] Establish beta/staging protection if relevant.
- [ ] Confirm next step with the owner.

---

## 15. New session checklist

At every new session:

- [ ] Read root `CLAUDE.md`.
- [ ] Read the relevant master/project standards.
- [ ] Read `docs/PROJECT_STATUS.md`.
- [ ] Query/read Graphify using the documented workflow.
- [ ] Verify Ponytail is active.
- [ ] Verify other required skills for the task.
- [ ] Inspect relevant source files and current Git status.
- [ ] Confirm the task, requirements and acceptance criteria.
- [ ] Identify tests and risks before implementation.
- [ ] Do not ask the owner to repeat information already present and verified.

---

## 16. Final instruction to Claude Code

This standard is mandatory for every project session.

Your responsibility is to maintain a reliable, compact and verifiable project memory system:

- `CLAUDE.md` tells you how to work.
- Project standards define quality requirements.
- `PROJECT_STATUS.md` tells you where the project stands.
- Requirements and decision documents define what is approved.
- Graphify connects the project's knowledge and points you to relevant files.
- Source code and tests establish what is actually implemented.
- QA reports record what was actually verified.

At every session start, recover context before acting. During work, keep the graph and documents current. At session end, leave a precise handover.

**Never rely on chat history as the only memory. Never store secrets in project memory. Never claim a tool, skill, graph update or test ran unless it actually did.**

The objective is that a completely fresh Claude Code session can continue the project accurately, safely and efficiently without the owner having to explain the project again.
