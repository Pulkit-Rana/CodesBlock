@AGENTS.md

## Claude Code

- Skills: `theme-ui-change` for visual work, `course-pages` for course, lesson, syllabus or progress work, `theme-security-review` before finishing anything that touches input, access, sign-in or payments. The owner runs `/ship-theme-change` to release.
- Rules in `.claude/rules/` load when you open matching files.
- A hook checks the syntax of each PHP, JS or JSON file you edit. Fix what it reports before moving on. It does not replace the full check script.
- Use plan mode for changes that touch more than three files, access control or checkout.
- Personal notes go in `CLAUDE.local.md`, which is not committed.
- Plugin source: when `../codesblock-core` and `../codesblock-commerce` exist beside this repository, read them to confirm how a `cbcore_*` or `cbcommerce_*` function behaves. They are private, so do not copy their code into this public repository. Edit them only when the owner asks.
- Browser: use the `playwright` MCP server to view pages at 1440, 900 and 390 px. On the live site only look: no form submissions, sign-ins, purchases or content changes.
- `wp-performance`, `wp-rest-api` and `wp-phpstan` are official WordPress skills; see `.claude/third-party/README.md`. Where they conflict with `AGENTS.md`, `AGENTS.md` wins. PHPStan is not set up here, so ask before adding it.
- Articles, lessons and other site copy: use the `codesblock-writing-style` skill if it is installed. It is private and ignored by Git.
