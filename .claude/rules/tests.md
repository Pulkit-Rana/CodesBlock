---
paths:
  - "tests/**/*.php"
---

# Tests

- This is a custom runner, not PHPUnit. Extend `CBTestCase`, name methods `test...`, and use only `assertTrue`, `assertFalse`, `assertEquals`, `assertContains` and `assertFileExists`.
- `assertEquals` compares with `===`, so `1` and `'1'` differ. `assertContains( $needle, $haystack )` works on strings only.
- Name files `tests/unit/class-test<subject>.php`. Files in `tests/security/` must start with `test-` or the runner skips them.
- Load `tests/bootstrap.php`, then `inc.php`. Set state through `$GLOBALS['_cb_mock_options']` and `$GLOBALS['_cb_mock_context']`, and reset it afterwards because it is shared across suites.
- If a WordPress function is missing, add a small mock to `tests/bootstrap.php` that matches core behavior.
- For a bug fix, run the new test before the fix and confirm that it fails.
- Mocks cannot prove that a page renders or that a plugin works. Do not present them as evidence of either.
