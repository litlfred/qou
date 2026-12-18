---
# qou-uist
$schema: bean/1.0.0
title: 'Site and PDF status visible on the site: last publish, last good PDF, build health'
status: completed
type: task
priority: normal
tags:
    - site
    - pdf
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

On 2026-12-11 the main paper PDF has failed since 13:48Z (first bad `6e4ccae`, #13380; root cause tracked in qou-h0v1, owned by the coordinator), and nothing on the site says so. The hourly site publish succeeds.

Done when: the footer or `/en/review/` shows the main commit the site was built from, its time, and the PDF state; when the latest PDF build fails, the site keeps linking the last good PDF and says which commit it is from. The CI log's undefined-macro linter currently lists TeX primitives (\csname, \ifcsname, \@ifundefined, \expandafter) as undefined, which hides the real errors: teach it the primitives (pipeline/latex-known-macros.json) or skip preamble code.

_2026-12-16T11:14:02Z_ — Claimed by claude/site-pdf-status — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

### Update (2026-12-16T11:50:42Z)
Completed across cat-harness-tools#2686 (041517b3e1f2), cat-harness#1514 (ea653517fe84), folio-assistant-sci#298 (b658176a74b8), qou#15153 (dffda0a2534), and 4-file repin qou#15160 (2882d62ad7a9).
