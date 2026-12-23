---
paths:
  - "**/*.php"
---

# PHP in this theme

- Start every new PHP file with the `ABSPATH` guard. Files under `tests/` and `scripts/` are run directly and do not need it.
- Escape late with the function for the context: `esc_html()`, `esc_attr()`, `esc_url()`, `wp_kses_post()`. For JSON in a script use `wp_json_encode()` or `wp_localize_script()`.
- Read request data as `sanitize_text_field( wp_unslash( $_GET['x'] ) )`. State changes need a nonce and a capability check.
- Redirect with `wp_safe_redirect()` followed by `exit`. Pass user-supplied return URLs through `codesblock_member_redirect()`.
- Access checks fail closed: if the plugin function is missing, treat protected content as locked.
- Lesson and premium text must not reach the HTML, `wp_localize_script()` data or REST output for a visitor without access. Hiding it with CSS is not protection.
- `phpcs:ignore` needs the exact sniff name and a reason.
- Avoid queries inside loops. Use `'no_found_rows' => true` when a list is not paginated.
- Enqueue assets from `functions.php`, only on the views that use them, with a `filemtime()` version.
