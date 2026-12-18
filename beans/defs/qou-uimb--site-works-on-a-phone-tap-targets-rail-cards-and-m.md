---
# qou-uimb
$schema: bean/1.0.0
title: 'Site works on a phone: tap targets, rail, cards and math on Android'
status: completed
type: task
priority: high
tags:
    - site
    - accessibility
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-16T00:30:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

The owner often reviews from an Android phone. Check the main site, the review page and the Lean viewer at phone width: rail opens and closes with one tap (only the [>] pin when shut, qou-ugjg), tap targets at least 44 px, no horizontal scroll on formulas (scroll inside the formula box instead), tables scroll inside their own box, contents card readable. Screenshots at 390 px width go in the PR. Fixes are platform CSS, then re-pin.

## 2026-12-16 — done (session_01Qmmkt8jubMAbobwUnGD4eY)
Surveyed at Pixel 7 (412 px) from the gh-pages build: front page, paper, one-page paper, review page, Lean index. Fixed and re-pinned (qou #14436, #15086): rail fold triangles 44 px (cat-harness-tools #2666, cat-harness #1507); one-page paper panned to 2047 px because railed standalone pages lacked narrow-viewport.css (cat-harness-tools #2669); Contents card rows and chapter buttons 19-25 px -> 44 px (folio-assistant-core #982); Lean index text flush to the edge (qou #14484). Rendered display formulas already scroll in their own box (overflow-x auto); tables via narrow-viewport.css. Screenshots: /mnt/project-files/ui-milestone-2026-12-07/phone/.
