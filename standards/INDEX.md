# Deep-Reference Standards Library

Long-form standards imported from the Website Engineering System. They are **not loaded by default**. The handbook chapter in the right-hand column is the rule owner; open the library file only when the task needs the extra detail (test matrices, edge cases, templates).

If a library file and a handbook chapter disagree, the handbook chapter wins.

| Topic | Library file | Handbook owner |
|-------|--------------|----------------|
| HTML to WordPress (master) | `CLAUDE_MASTER_STANDARD_HTML_TO_WORDPRESS.md` | 33 |
| WordPress development | `WORDPRESS_DEVELOPMENT_STANDARD.md` | 33 |
| Content modelling, ACF conversion | `UNIVERSAL_CONTENT_MANAGEMENT_HTML_TO_WORDPRESS_CONVERSION_STANDARD.md` | 33 |
| CPT, taxonomy, ACF, dynamic templates | `UNIVERSAL_WORDPRESS_CPT_TAXONOMY_ACF_DYNAMIC_TEMPLATE_ARCHITECTURE_STANDARD.md` | 33 (library only for CPT detail) |
| Plugin and theme compatibility | `UNIVERSAL_WORDPRESS_PLUGIN_THEME_COMPATIBILITY_ENGINEERING_STANDARD.md` | library only |
| WordPress DB migration, backup, recovery | `UNIVERSAL_WORDPRESS_DATABASE_MIGRATION_BACKUP_RECOVERY_STANDARD.md` | 34, 38 |
| Theme, hooks, WooCommerce, WP SEO, admin UI, media, launch, handover | `WORDPRESS_WEBSITE_ENGINEERING_STANDARDS_DOCUMENTS_23_TO_30_COMPLETE.md` (docs 23-30) | 33, 37, 39 |
| React / Next.js | `REACT_NEXTJS_APPLICATION_DEVELOPMENT_STANDARD.md` | 29 |
| QA and security | `UNIVERSAL_QA_SECURITY_STANDARD.md` | 21, 32, FRONTEND-QA-TEST.md |
| Web security and performance | `UNIVERSAL_WEB_SECURITY_PERFORMANCE_ENGINEERING_STANDARD.md` | 15, 32 §7 |
| UI/UX design engineering | `UNIVERSAL_UI_UX_DESIGN_ENGINEERING_STANDARD.md` | 03, 10, 35 §6 |
| Animation and motion | `UNIVERSAL_FRONTEND_ANIMATION_MOTION_ENGINEERING_STANDARD.md` | 31, 13 |
| Accessibility / WCAG | `UNIVERSAL_ACCESSIBILITY_WCAG_COMPLIANCE_STANDARD.md` | 14 |
| Browser and device testing | `UNIVERSAL_BROWSER_COMPATIBILITY_CROSS_DEVICE_TESTING_STANDARD.md` | 19 |
| Forms, validation, SMTP, email | `UNIVERSAL_FORMS_VALIDATION_SMTP_EMAIL_DELIVERY_STANDARD.md` | 36 |
| Technical SEO | `UNIVERSAL_SEO_TECHNICAL_SEO_STANDARD.md` | 37 |
| Git, deployment, DevOps | `UNIVERSAL_GIT_DEPLOYMENT_DEVOPS_STANDARD.md` | 38, 34 |
| Project workflow and delivery | `UNIVERSAL_PROJECT_WORKFLOW_DELIVERY_STANDARD.md` | 02, 22 |
| Database, API, backend | `UNIVERSAL_DATABASE_API_BACKEND_ENGINEERING_STANDARD.md` | library only |
| Third-party integrations, automation | `UNIVERSAL_WEBSITE_INTEGRATIONS_AUTOMATION_STANDARD.md` | library only |
| Maintenance, monitoring, incidents | `UNIVERSAL_WEBSITE_MAINTENANCE_MONITORING_INCIDENT_RESPONSE_STANDARD.md` | 39 §6 (library for incidents) |
| Claude Code session memory, Graphify | `CLAUDE_CODE_GRAPHIFY_SESSION_MEMORY_STANDARD.md` | 35 |

Not imported: the cinematic product-launch video standard (not frontend engineering).

## Selection by task

- **HTML to WordPress:** 33, 32, 36, 37, 14, 19, 38, 39. Library: master, content conversion, CPT/ACF, docs 23 and 28.
- **WordPress custom feature or WooCommerce:** 33, 36, 38. Library: development, docs 24 and 25, plugin compatibility.
- **Next.js:** 29, 14, 19, 36, 37. Library: React/Next.js, animation.
- **QA only:** 21, 32, 14, 19, 36. Library: QA and security.
- **Launch:** 39, 37, 38, 15, 36. Library: migration/backup, maintenance.
- **Backend or API work:** library database/API standard and integrations standard.

Never read the whole library. Open one file, one section at a time.
