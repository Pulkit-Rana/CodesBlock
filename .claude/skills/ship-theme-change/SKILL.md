---
name: ship-theme-change
description: Check, commit and release a finished CodesBlock theme change. Run only when the owner invokes it.
disable-model-invocation: true
argument-hint: "[pr | live]"
---

# Ship a theme change

Requested target: `$ARGUMENTS`. If it is empty, use `pr`.

1. `git status` and `git diff`. Stop if there are unrelated edits, secrets, exports or generated files, and list them.
2. If on `main`, create a branch first.
3. Run the full check script. Stop on any failure.
4. If the change touches input, access, sign-in or payments, follow `.claude/skills/theme-security-review/SKILL.md`.
5. Commit the intended files by name, not with `git add -A`. Use a Conventional Commit message.
6. Push the branch and open a pull request with `.github/PULL_REQUEST_TEMPLATE.md`. Tick only what was done and paste the real test summary.
7. Wait for CI and report each failing job with its cause.

**For `pr`, stop here** and give the owner the link.

**For `live`:**

1. Show the commit list and the pages affected. Ask the owner to confirm, because merging deploys to the live site.
2. After a yes, merge the pull request.
3. Give Hostinger time to deploy, then check the affected pages on https://codesblock.io, plus the homepage, `/articles/`, `/courses/` and one course. If old CSS or markup appears, the page cache may need clearing in hPanel.
4. If a page is broken, propose `git revert <sha>` straight away.

Report the commit, the pull request, the CI result and what was checked live. Do not say it is live until the change is visible on the site.
