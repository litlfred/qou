---
# qou-uipv
$schema: bean/1.0.0
title: 'Staging previews actually used: every content PR Carl must review gets a preview URL'
status: completed
type: task
priority: high
tags:
    - site
    - previews
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-19T03:50:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

Since 2026-12-04 previews build only for PRs labelled `preview` (owner tap; workflow `preview-on-label.yml`). On 2026-12-11 gh-pages `branches/` holds exactly one preview (`claude-mass-energy-early-2026-12-10`), while ~40 PRs are open, many of them content changes awaiting the owner.

Done when: (1) the skills that open content PRs needing an owner card add the `preview` label and put the preview URL in the card's thread post; (2) `/en/review/` lists live previews with their PR and age, and drops a preview when its PR closes (prune job); (3) a preview build failure is reported on the PR. Keep Actions minutes low: label-only stays the rule.

## 2026-12-19 — completed (bean triage, thread "Drain open beans and epics")
All three done-when items landed in c0676791c4: (1) kg-update skill labels owner-card content PRs `preview` and puts the link on the card; (2) preview-index.yml writes branches/index.jsonld for /en/review/ and retires previews on PR close; (3) a failed preview build is commented on the PR.
