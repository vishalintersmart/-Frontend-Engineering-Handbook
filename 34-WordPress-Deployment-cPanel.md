# 34 – WordPress Deployment (Local by Flywheel → GitHub → cPanel)

> **Status:** Standard Deployment Procedure
>
> **Applies To:** WordPress projects built in Local by Flywheel and hosted on cPanel, deployed by Git and terminal only.
>
> **Related Chapters:** 22 Delivery, 33 WordPress Standards.

Flow: Local WordPress → GitHub → cPanel server → production database → live site.

**Never paste a real token, password or PAT into a document, chat, screenshot or source file.** If one was shared anywhere, treat it as leaked and rotate it.

---

# Project values (fill per project)

| Value | Example |
|-------|---------|
| Project name | `caspian` |
| Local path | `D:/wp sites/caspian/app/public` |
| GitHub org / repo / branch | `career-maker` / `caspianbeta` / `main` |
| cPanel user | `franciscaninter` |
| Server directory | `~/wp.intersmarthosting.in/caspwp` |
| Production URL | `https://wp.intersmarthosting.in/caspwp` |
| Local URL / DB / port | `http://project.local` / `local` / from Local's Database tab |

Confirm the directory is the domain's real document root before starting.

# Prerequisites

Local: Local by Flywheel, Git, GitHub access, `mysqldump.exe`, SSH/SCP. Server: SSH or cPanel Terminal, Git, PHP, MySQL client, WP-CLI (or the PHAR), UAPI access, free disk.

Security: a fresh minimum-scope GitHub token per job (or an SSH deploy key), revoked afterwards. Never commit `wp-config.php` or a database dump. One database and user per project.

# Phase A: push to GitHub (local)

```bash
cd "D:/wp sites/PROJECT_NAME/app/public"
printf 'wp-config.php\nwp-content/debug.log\n*.log\n' > .gitignore
git init -b main
git remote add origin https://github.com/<ORG>/<REPO>.git
git add -A && git commit -m "Initial WordPress deployment"
git push -u origin main
```

Add any env files, backups or dumps to `.gitignore` first. Keep `wp-content/uploads` if production needs the media. Authenticate with Git Credential Manager or an SSH key. Do not embed a token in the remote URL: it is stored in `.git/config`.

# Phase B: export the local database

Find the port in Local → Database tab.

```powershell
"%APPDATA%\Local\lightning-services\mysql-8.4.0\bin\win64\bin\mysqldump.exe" -h127.0.0.1 -P<LOCAL_DB_PORT> -uroot -proot --single-transaction --default-character-set=utf8mb4 local > PROJECT_NAME.sql
Get-Item PROJECT_NAME.sql
```

Adjust the binary path to the installed MySQL version. The dump holds user data and password hashes. Never commit it, never leave it in a public directory.

# Phase C: clone on cPanel

```bash
cd ~/DOMAIN_ROOT/PROJECT_DIRECTORY
ls -la                       # must be empty; back up first if not
git clone https://github.com/<ORG>/<REPO>.git .
git remote -v                # no token in the URL
```

If the repo is private, use an SSH deploy key, or a one-time token and then `git remote set-url origin https://github.com/<ORG>/<REPO>.git`.

# Phase D: production database and user

```bash
PFX="${USER}_"                        # use the exact prefix cPanel shows
DB="${PFX}projectdb"; DBU="${PFX}projectuser"
DBP="$(openssl rand -base64 18 | tr -dc 'A-Za-z0-9')"
uapi Mysql create_database name="$DB"
uapi Mysql create_user name="$DBU" password="$DBP"
uapi Mysql set_privileges_on_database user="$DBU" database="$DB" privileges=ALL%20PRIVILEGES
```

Every call must return `status: 1`. Stop and fix on any failure (wrong prefix, wrong argument name, earlier step failed). Do not store the credentials in Git or a public file.

# Phase E: wp-config.php

```bash
cp wp-config-sample.php wp-config.php
sed -i "s/database_name_here/$DB/; s/username_here/$DBU/; s/password_here/$DBP/" wp-config.php
curl -s https://api.wordpress.org/secret-key/1.1/salt/ > /tmp/salts.txt
sed -i "/AUTH_KEY/,/NONCE_SALT/d" wp-config.php
sed -i "/DB_COLLATE/r /tmp/salts.txt" wp-config.php
rm /tmp/salts.txt
php -l wp-config.php         # must report no syntax errors
```

Never print `grep DB_ wp-config.php` into shared output: it exposes credentials.

# Phase F: transfer and import

```bash
# from local PowerShell
scp "D:/wp sites/PROJECT_NAME/app/public/PROJECT_NAME.sql" <CPANEL_USER>@<HOST>:~/DOMAIN_ROOT/PROJECT_DIRECTORY/
# custom port: scp -P <PORT> ...
# on the server
ls -la PROJECT_NAME.sql
DBP=$(sed -n "s/.*DB_PASSWORD', '\([^']*\)'.*/\1/p" wp-config.php)   # if the shell was reopened
mysql -u "$DBU" -p"$DBP" "$DB" < PROJECT_NAME.sql && echo IMPORT_OK
```

Wait for `IMPORT_OK`. On failure check credentials, privileges, dump integrity, disk space.

# Phase G: replace the local URL

```bash
wp option get siteurl
wp search-replace 'http://PROJECT.local' 'https://LIVE_DOMAIN/PROJECT_PATH' --all-tables --skip-columns=guid
wp option get siteurl && wp option get home
wp rewrite flush
rm PROJECT_NAME.sql
```

WP-CLI handles serialized data; do not use a plain SQL replace. Without WP-CLI: `curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar` then `php wp-cli.phar ...`.

# Phase H: permissions

```bash
find . -type d -exec chmod 755 {} \;
find . -type f -exec chmod 644 {} \;
chmod 600 wp-config.php
```

Baseline only. Confirm ownership and the host's PHP execution model first. Never change ownership recursively without checking.

# Phase I: verify

Homepage loads, no DB error, URLs are production, HTTPS works, admin login works, pages/posts/menus/media/plugins/theme/forms all work, internal links point to production, no PHP or console errors, responsive OK. Then run `WORDPRESS-QA-CHECKLIST.md`.

- 404s on pages: Settings → Permalinks → Save.
- Missing images: check `wp-content/uploads/`, permissions, media URLs.
- Remove leftovers such as `local-xdebuginfo.php`.

# Phase J: later updates

```bash
# local
git add -A && git commit -m "Website updates" && git push origin main
# server
cd ~/DOMAIN_ROOT/PROJECT_DIRECTORY && git pull origin main
```

Git updates theme, plugin and custom PHP files, CSS/JS and committed uploads. It does **not** update pages, posts, menus, widgets, plugin settings, users or content: those live in the database.

**Never re-import the local database into production** unless you mean to overwrite live data (new enquiries, users, orders, content). Take and verify a backup first and get explicit approval.

# Backup and restore

```bash
mysqldump -u "$DBU" -p"$DBP" "$DB" > backup.sql && ls -lh backup.sql
mysql -u "$DBU" -p"$DBP" "$DB" < backup.sql        # replaces current contents
```

Store backups outside the public web directory.

# Troubleshooting

| Problem | Cause | Fix |
|---------|-------|-----|
| DB name lacks required prefix | Wrong cPanel prefix | Use the exact prefix in the UAPI error |
| "Provide the password argument" | Wrong argument name | Use `password=` |
| `set_privileges` error | DB or user creation failed | Re-check earlier UAPI output |
| Error establishing database connection | Bad credentials or privileges | Verify `wp-config.php` and privileges |
| `git` not found | Git not enabled | Ask the host to enable Git |
| PHP syntax error | Invalid `wp-config.php` | `php -l wp-config.php` |
| SCP prints usage | Missing source or destination | Check both arguments |
| `!` command error in PowerShell | Claude Code `!` prefix pasted | Remove the leading `!` |
| 404 on pages | Rewrite rules stale | Save Permalinks |
| Images missing | Uploads not transferred or wrong URLs | Check uploads and media URLs |
| Local domain still shown | Replace incomplete | Back up, re-run `search-replace` |
| `git pull` conflicts | Server and local diverged | Inspect and resolve first |
| Permission denied | Wrong ownership or modes | Check account ownership |

# Security checklist

- **GitHub:** fresh minimum-scope token per job, never committed, never in logs or screenshots, removed from remotes, revoked after.
- **WordPress:** `wp-config.php` out of Git, dedicated production DB, strong DB password, fresh salts, `600` on `wp-config.php`, no exposed credentials, dumps deleted after import, backups outside the web root.
- **Server:** SSH used securely, no passwords in shell history, target directory verified before cloning, backup before DB changes, no needless permission changes, temporary files removed.

# Deployment record

Fill in per project: GitHub repo created · local files pushed · DB exported · server directory prepared · repo cloned · DB and user created · privileges set · `wp-config.php` configured · DB imported · URLs replaced · permissions set · site verified · dump deleted · temporary token revoked.
