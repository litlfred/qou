---
# qou-uirq
$schema: bean/1.0.0
title: 'Render QA on the published site: broken pages, leaked markers, failed loads'
status: completed
type: task
priority: normal
tags:
    - site
    - qa
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

One QA pass over the built site, run post-merge (warn-only, per the gate rule), that reports: pages that fail to hydrate (the "loading..." the owner saw 2026-12-01), blocks whose IRI page is missing (qou-ur83 promised one per block), margin markers leaking into titles (qou-k8q6), unresolved `:val[...]` values (qou-h59j), dead internal links, and missing translations per locale (ar es fr ru zh). Output one page under `/en/qa/` with counts and a ratchet so the counts only go down.

## 2026-12-16: PR #15156

QA writer `site-render-qa` (axis site-build) runs with the other post-merge writers and is drawn on /en/qa/ under "Site build". Six checks, including a headless-Chromium load check over 100 sampled pages; ratchet in docs/qa/site-render-baseline.json. First counts at gh-pages 12a8f7d: hydration 1 (cat-harness-tools/index.html, missing rail script), missing block pages 1, leaked markers 0, raw values 0, dead internal links 2573, missing translations 35. Done when #15156 merges and the first post-merge QA publish shows the Site build section. Thread "Add post-merge render QA for the site".

### Update (2026-12-16T11:50:42Z)
Completed via qou#15156 (1680113001f): post-merge site-render-qa + Chromium hydration QA writer on /en/qa/ with docs/qa/site-render-baseline.json.
