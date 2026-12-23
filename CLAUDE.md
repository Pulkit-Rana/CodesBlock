@AGENTS.md

## Claude Code

- Skills: `theme-ui-change` for visual work, `course-pages` for course, lesson, syllabus or progress work, `theme-security-review` before finishing anything that touches input, access, sign-in or payments. The owner runs `/ship-theme-change` to release.
- Rules in `.claude/rules/` load when you open matching files.
- A hook checks the syntax of each PHP, JS or JSON file you edit. Fix what it reports before moving on. It does not replace the full check script.
- Use plan mode for changes that touch more than three files, access control or checkout.
- Personal notes go in `CLAUDE.local.md`, which is not committed.
