---
name: theme-ui-change
description: Change how the CodesBlock theme looks or behaves in the browser. Use for layout, styling, spacing, mobile or responsive fixes, new sections, dialogs, cards, headers, footers, homepage or article page design, and "this looks wrong" reports.
---

# Theme UI change

## 1. Locate the real source

1. Name the template that renders the page, using the file map in `AGENTS.md`.
2. Search for the element's class across `assets/css/` and list every match in load order (`docs/ai/PROJECT_REFERENCE.md`). The last matching rule is normally the one in effect.
3. Check whether the text is Customizer or WordPress content. If it is, tell the owner which Admin screen changes it.

For a bug, state the cause and the rule or line behind it before editing.

## 2. Decide the smallest change

- Extend a component that exists. Look at `template-parts/` and the area's stylesheet before creating one.
- For a new section, write down its one job, its content source, and its empty, long-text and signed-out states.
- Match the current look: Source Sans 3, navy ink, blue for actions, green for progress and success. Do not introduce a new visual style unless asked.
- Never invent proof. No made-up learner counts, ratings, testimonials, logos or outcomes. Use real data or leave the element out.

## 3. Build

- Semantic HTML first: one `h1`, headings in order, `button` for actions and `a` for navigation.
- Mobile layout must work without horizontal scrolling at 390 px.
- Dialogs need a label, focus moved in and returned, and Escape to close.

## 4. Verify

1. Run the full check script.
2. If a browser tool and a local site are available, view the page at 1440, 900 and 390 px, signed out and signed in when both exist. Check the console for errors.
3. Check a second page that loads the same stylesheet. `main.css` and `polish.css` affect every page.
4. If you could not view the page, say "not visually verified" and list the URLs and widths for the owner to check.

## Report

What changed, the files, the check summary, what was viewed, and anything left unverified.
