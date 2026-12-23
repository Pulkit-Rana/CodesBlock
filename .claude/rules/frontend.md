---
paths:
  - "assets/css/**/*.css"
  - "assets/js/**/*.js"
---

# CSS and JavaScript

- Read "CSS load order" in `docs/ai/PROJECT_REFERENCE.md` first. When a rule has no effect, a later file is usually overriding it. Find that rule rather than adding `!important`.
- Edit the existing rule for a component. Do not append another override block to the end of a file.
- Use the tokens: `--ink`, `--muted`, `--line`, `--paper`, `--blue`, `--green`, `--radius` from `main.css`, and `--type-*` from `typography.css`. No new hex value when a token fits.
- Use the class prefix for the area: `cbl-`, `cbx-`, `cba-` or `cb-`.
- Prefer the existing breakpoints 980, 900, 640 and 520 px.
- Keep visible focus styles, 44 px touch targets and `prefers-reduced-motion` handling.
- JavaScript is plain browser code in an IIFE with no build step. Select elements with `data-*` attributes, and return early when they are absent.
- Print text with `textContent`. Never put unescaped data into `innerHTML`.
- When adding an asset, also add it to `tests/unit/class-testassetmanifest.php`, and add scripts to the `jsFiles` list in `.github/workflows/code-checks.yml`.
