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
updated_at: 2026-12-20T11:52:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

Since 2026-12-04 previews build only for PRs labelled `preview` (owner tap; workflow `preview-on-label.yml`). On 2026-12-11 gh-pages `branches/` holds exactly one preview (`claude-mass-energy-early-2026-12-10`), while ~40 PRs are open, many of them content changes awaiting the owner.

Done when: (1) the skills that open content PRs needing an owner card add the `preview` label and put the preview URL in the card's thread post; (2) `/en/review/` lists live previews with their PR and age, and drops a preview when its PR closes (prune job); (3) a preview build failure is reported on the PR. Keep Actions minutes low: label-only stays the rule.

- 2026-12-20T11:05:00Z: claimed by thread 'Catch unresolved value tokens in rendering' (session_01Qmmkt4tjYwXRkDpmxdQaM7), owner 2026-12-20 "drain work item backlog".

## 2026-12-20 progress (render lane)
- Criteria 1–3 are in place: kg-update skill asks for the `preview` label and link; `preview-index.yml` (hourly, green) writes `branches/index.jsonld`, lists previews with PR, retires closed ones, reports failed builds.
- Gap found: previews whose PR fell out of the 300-PR closed listing stayed live with no PR. Fix: PR #16080 (issue #16079). Close this bean when #16080 merges.

## 2026-12-20 closed
PR 16080 merged 2026-12-20T11:51Z. All three done-when criteria hold: the label and link skill rule, the live preview index with PR and age (pruning on close, now also for previews whose PR fell out of the recent list), and failed-build reporting.
