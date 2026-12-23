# CodesBlock theme: instructions for coding agents

CodesBlock (https://codesblock.io) teaches system design, production AI and interview skills to working developers. This repository is **only the custom classic PHP theme** for that WordPress site. No page builder output, no block theme, no build step, no framework.

## The rule that matters most

**A push to `main` deploys to the live site.** Hostinger copies `main` to `wp-content/themes/codesblock` with no staging step.

- Work on a branch (`feat/<slug>`, `fix/<slug>`, `security/<slug>`, `chore/<slug>`).
- Never push to `main`, merge into it, or force-push any branch unless the owner asks for that in the current conversation. This takes priority over `.agents/rules/autonomous.md`, which covers local work only.
- Rollback is `git revert` plus a push. It does not restore WordPress data.

## Commands

| Purpose | Linux, macOS, Git Bash | Windows PowerShell |
|---|---|---|
| All local checks | `bash scripts/run-checks.sh` | `powershell -ExecutionPolicy Bypass -File scripts/run-checks.ps1` |
| Tests only | `php tests/run-tests.php` | same |
| Lint one PHP file | `php -l <file>` | same |
| Syntax-check one script | `node --check assets/js/<file>.js` | same |

If `php` is not on PATH on Windows, `run-checks.ps1` finds the copy bundled with LocalWP. CI also runs WordPress Coding Standards (`phpcs --standard=WordPress`) on changed PHP files; the local scripts do not.

## What belongs where

| Request | Where it is done |
|---|---|
| Layout, styling, templates, front-end behavior | This repository |
| Articles, courses, lessons, menus, media, SEO titles | WordPress Admin |
| Homepage copy, promo bar, footer and social links | Customizer (`codesblock_customize_register()`) |
| Course post types, lesson records, content protection, ratings | CodesBlock Core plugin (`cbcore_*`), separate private repo |
| Membership levels, checkout URLs, progress, newsletter opt-in | CodesBlock Commerce plugin (`cbcommerce_*`), separate private repo |

If a request belongs in Admin or a plugin, say so and stop. Do not imitate it with hardcoded theme content. Never invent a plugin function: the ones the theme uses are listed in `docs/ai/PROJECT_REFERENCE.md`.

## File map

- `functions.php`: setup, enqueues, redirects, security headers, Customizer, promo bar, `codesblock/v1/stats` route
- `inc.php`: testable helpers (URLs, syllabus parsing, phases, progress, sign-in, payment readiness)
- `front-page.php`, `page-articles.php`, `single.php`: homepage, article list, article
- `archive-course.php`, `single-course.php`, `single-course_lesson.php`: course list, course landing page, lesson reader
- `page-my-learning.php`: signed-in dashboard and sign-in destination
- `template-parts/`: `paywall.php` (sign-in dialog and plans), `course-curriculum.php`, `course-map.php`, `course-ai-tutor.php`, cards, newsletter
- `assets/css`, `assets/js`: hand-written files served as they are
- `tests/`: small custom runner with WordPress mocks in `tests/bootstrap.php`; it is not PHPUnit

## Conventions

- Prefix functions `codesblock_`; prefix template-level variables `$codesblock_`.
- Put logic in `inc.php` where a test can reach it. Keep templates to reading data and printing it.
- PHP must run on 8.1, 8.2 and 8.3. Tabs in PHP, `array()` syntax, Yoda conditions, a docblock on every function.
- Escape at the point of output. Sanitize input after `wp_unslash()`. Text domain is `codesblock`.
- No new dependency, build tool, CDN or library without the owner's agreement.
- Every course uses the same template. No slug checks and no copy for one specific course.

## Definition of done

1. The full check script passes. Quote its summary; never claim a result you did not see.
2. New logic and bug fixes have a test in `tests/unit/`.
3. For UI changes, the page was viewed at 1440, 900 and 390 px wide. If you could not view it, say so.
4. `git diff` contains only what the task needs, with no secrets, exports or generated files.
5. The commit follows Conventional Commits, for example `fix(course): keep the enrol card visible on tablets`.

## More detail, read when relevant

- `docs/ai/PROJECT_REFERENCE.md`: post types, meta keys, plugin functions, CSS load order
- `docs/ai/SOURCES.md`: which documentation to trust for which question
- `.claude/skills/*/SKILL.md`: step-by-step procedures; agents other than Claude Code can read them as plain documents
- `STRICT_AI_CHECKS.md`: the full verification policy
- `DEPLOYMENT.md`, `CODEBLOCK-MAINTENANCE.md`: hosting and WordPress Admin tasks
