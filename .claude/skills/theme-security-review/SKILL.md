---
name: theme-security-review
description: Review CodesBlock theme changes for security problems. Use before finishing work that touches request input, output of stored data, redirects, sign-in, membership access, checkout, REST routes, AJAX, headers or .htaccess, and when asked for a security review or audit.
---

# Theme security review

Review the diff (`git diff main...HEAD` plus uncommitted changes), then follow each changed value from where it enters to where it is used. `scripts/sast-scan.php` only matches a few obvious patterns, so a clean scan is not a review.

## Questions to answer with evidence

1. **Output:** is every dynamic value escaped for its context, including inside attributes, URLs, inline styles and JSON?
2. **Input:** is each request value unslashed, sanitized and limited to expected values?
3. **State change:** is there a nonce and a capability or ownership check? A nonce alone does not authorize anyone.
4. **Access:** can a signed-out visitor get protected text through HTML source, localized script data, REST, excerpts, feeds or search? What happens if the plugin function is missing?
5. **Redirects:** does each destination pass `wp_validate_redirect()` or `codesblock_member_redirect()`, and does `exit` follow?
6. **Payments:** can any path reach checkout while a test gateway is configured?
7. **REST:** is a public `permission_callback` intentional, and is all returned data safe to publish?
8. **Caching:** could a personalized or sign-in response be stored by the page cache?
9. **Repository:** does the diff contain credentials, customer data, exports or internal URLs? This repository is public.

## Report

For each finding give severity, `file:line`, how it could be triggered, and the fix. Separate confirmed problems from suspicions. If there are none, say what you checked and what you could not check, such as plugin code.

This repository is public, so do not describe an unfixed vulnerability in an issue, pull request or commit message. Tell the owner directly and follow `SECURITY.md`.
