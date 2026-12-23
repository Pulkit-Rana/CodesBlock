---
name: course-pages
description: Work on CodesBlock courses in the theme. Use for the course landing page, course archive, lesson reader, curriculum or syllabus display, course map, AI tutor section, enrol card, pricing display, progress, resume links, or the My learning dashboard.
---

# Course pages

Read `docs/ai/PROJECT_REFERENCE.md` first. It has the meta keys, syllabus format and plugin functions.

## Trace the data before editing

| Area | Path |
|---|---|
| Landing page | `single-course.php` to `template-parts/course-curriculum.php` and `course-ai-tutor.php`, styled by `course-landing.css` |
| Lesson | `single-course_lesson.php` to `template-parts/course-map.php`, styled by `course-learning.css` |
| Progress | `codesblock_record_lesson_visit()` to `codesblock_lesson_progress_percent()` to `cbcommerce_set_course_progress()` |
| Plans and sign-in | `template-parts/paywall.php`, `assets/js/member.js`, `account.css` |
| Payment readiness | `codesblock_payments_live()` in `inc.php` |

## Rules that are easy to break

1. **One template for all courses.** Course facts come from WordPress. If a course needs a new field, that is a CodesBlock Core change: describe the field and stop.
2. **Two syllabus parsers.** Change both or neither. Module indexes must match `_cbcore_lesson_module`.
3. **Progress only moves forward** and reaches 100 only at the final lesson.
4. **Never send buyers to a test gateway.** Purchase buttons depend on `codesblock_payments_live()`. Keep `codesblock_block_test_checkout()` working.
5. **Locked means absent.** Do not output protected lesson text, summaries or FAQs for visitors without access.
6. **Prices are data.** Show what the meta or membership level says. Never write a price, discount or deadline into a template.

## States to cover

- Visitor: signed out, signed in without a plan, paying member, administrator
- Course: free, paid, payments not live, no syllabus, no lessons, fewer than ten modules, ten or more with a bonus
- Plugins: Core or Commerce inactive. The page must not fatal, and protected content must stay locked.

## Verify

Add tests for parsing, phase or progress changes, including empty input and a bonus module. Run the full check script. List which states you viewed and which you only reasoned about.
