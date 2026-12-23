# Project reference

Facts read from the theme source. If this file and the code disagree, the code is right: update this file in the same change.

## Content model

| Type | Slug | Owner | Template |
|---|---|---|---|
| Article | `post` | WordPress | `single.php` |
| Course | `course` | CodesBlock Core | `single-course.php`, `archive-course.php` |
| Lesson | `course_lesson` | CodesBlock Core | `single-course_lesson.php` |

### Post meta the theme reads

| Key | On | Meaning |
|---|---|---|
| `_codesblock_premium` | post | Article is for members |
| `_course_syllabus` | course | Curriculum text, format below |
| `_course_price`, `_course_original_price` | course | Displayed prices |
| `_course_level`, `_course_duration`, `_course_badge` | course | Card and hero facts |
| `_course_features`, `_course_what_you_learn` | course | Landing page lists |
| `_course_ai_summary`, `_course_ai_faqs` | course | Course guide text; FAQs are JSON |
| `_cbcore_lesson_module` | course_lesson | Zero-based module index |
| `_cbcore_lesson_position` | course_lesson | One-based position in the module |

### User meta

`codesblock_last_lesson` (course ID to lesson ID), `codesblock_marketing_consent`, `xs_social_register_by` (written by WP Social).

## Syllabus format

```text
## Module 3 · Safe change (Week 4)
- Lesson title
- Lab: build a rate limiter
- Mock: defend your design
## Bonus · Extra cases
- Case: design a feed
```

- `##` starts a module. A short part before `·`, `:` or a spaced dash becomes the label; a trailing `( )` becomes the schedule.
- `-` starts an item. Its opening word sets the kind: lab, drill, fix, mock, case, capstone, deliverable, otherwise lesson.
- **Two parsers read this text.** `codesblock_parse_course_syllabus()` in `inc.php` feeds the landing page. `codesblock_get_course_outline()` in `functions.php` feeds the lesson page and course map. A format change must update both, or module numbers and progress drift apart.
- `codesblock_course_phases()` splits courses with ten or more core modules into classic, AI and lead phases. Shorter courses get one phase.

## Plugin functions the theme calls

Wrap each call in `function_exists()` with a safe fallback.

- **Core:** `codesblock_user_can_view_protected_content()`, `cbcore_get_course_lessons()`, `cbcore_get_first_course_lesson()`, `cbcore_get_lesson_course_id()`, `cbcore_get_course_learners_count()`, `cbcore_get_engagement_metrics()`, `cbcore_render_engagement_summary()`, `cbcore_render_engagement_controls()`
- **Commerce, access:** `cbcommerce_is_frontend_member()`, `cbcommerce_user_can_access_admin()`, `cbcommerce_user_has_paid_access()`, `cbcommerce_user_can_track_course()`
- **Commerce, payments:** `cbcommerce_payments_ready()`, `cbcommerce_india_payments_ready()`, `cbcommerce_level_id()`, `cbcommerce_checkout_url()`, `cbcommerce_promo_offer()`
- **Commerce, member:** `cbcommerce_member_home_url()`, `cbcommerce_member_profile_url()`, `cbcommerce_profile_edit_url()`, `cbcommerce_get_course_progress()`, `cbcommerce_set_course_progress()`, `cbcommerce_get_user_course_progress()`, `cbcommerce_subscribe_mailpoet()`, `cbcommerce_mailpoet_list_id()`, `cbcommerce_allowed_interests()`
- **AJAX:** `cbcommerce_start_course` and the member forms use the `cbcommerce_member` nonce from `cbMemberData` in `member.js`. The plugin owns the handlers.
- **Third party:** Paid Memberships Pro (`pmpro_*`), Knit Pay, MailPoet, WP Social by Wpmet, Yoast SEO. Some older documents say Nextend Social Login; the code integrates WP Social.

## CSS load order

1. `main.css`: base tokens and components
2. `member.css`: member and dialog base
3. `polish.css`: surface treatment and refinements
4. `course-portal.css`: courses and premium articles only
5. `course-learning.css`: lessons only
6. `typography.css`: type scale (hook priority 99)
7. `responsive.css`: shared breakpoints
8. `course-landing.css`: single course only (priority 100)
9. `account.css`: sign-in dialog, plans, newsletter, My learning (priority 100)

`member-dashboard.css` is not enqueued by the theme. Check before editing it. `editor.css` styles the WordPress editor only.

| Class prefix | Use |
|---|---|
| `cbl-` | Course landing page |
| `cbx-` | Dialogs and plans |
| `cba-` | My learning |
| `cb-` | Shared, member and lesson components |
