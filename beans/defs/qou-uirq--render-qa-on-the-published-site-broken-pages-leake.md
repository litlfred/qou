---
# qou-uirq
$schema: bean/1.0.0
title: 'Render QA on the published site: broken pages, leaked markers, failed loads'
status: todo
type: task
priority: normal
tags:
    - site
    - qa
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-11T14:45:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

One QA pass over the built site, run post-merge (warn-only, per the gate rule), that reports: pages that fail to hydrate (the "loading..." the owner saw 2026-12-01), blocks whose IRI page is missing (qou-ur83 promised one per block), margin markers leaking into titles (qou-k8q6), unresolved `:val[...]` values (qou-h59j), dead internal links, and missing translations per locale (ar es fr ru zh). Output one page under `/en/qa/` with counts and a ratchet so the counts only go down.
