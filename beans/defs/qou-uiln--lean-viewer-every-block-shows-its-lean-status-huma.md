---
# qou-uiln
$schema: bean/1.0.0
title: 'Lean viewer: every block shows its Lean status, human statement and source link in one glance'
status: todo
type: feature
priority: high
tags:
    - site
    - lean
created_at: 2026-12-11T14:45:00Z
updated_at: 2026-12-11T14:45:00Z
parent: qou-ufju
---

Owner, 2026-12-11 14:25Z (card tap in project thread "Plan the UI milestone"): "The qou site (all of it)" on "Which UI should the UI milestone cover?". Survey of gh-pages and Actions at 14:30-14:45Z the same day.

The Lean viewer lives at `/en/lean/qou/` (viewer.js, kg-render.js, lean-decl.js). Owner rulings it must serve: only Lean with a human semantic equivalent counts (2026-11-28); "not proved here" becomes "pending" plus a link (qou-nnct); per-theorem stranglers mark the one archimedean step.

Done when, for each paper block page and each Lean declaration page: (1) a status chip reads one of proved / pending (sorry) / named hypothesis / conjecture, using the SKOS tier words (qou-5br2); (2) the human statement sits beside the Lean statement; (3) the chip links both ways, block to declaration and back; (4) an archimedean/transcendental step is flagged as such; (5) the chip is computed from the KG, never hand-written. Survey first: list which of these the viewer already does, then file platform PRs for the rest.
