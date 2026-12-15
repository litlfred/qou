---
# qou-3y4s
$schema: bean/1.0.0
title: 'Accuracy: Kazhdan–Lusztig basis conditioning for MPFR evaluation at real q'
status: todo
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T17:10:49Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

KL structure constants are positive (Elias–Williamson 2014), so evaluating products in the C_w basis at real q>0 avoids cancellation. Test whether hecke-engine's MPFR paths lose fewer digits in the KL basis than in the T_w basis on the same inputs (kazhdan_lusztig.rs exists). Report digits lost per basis; no change to results expected, only conditioning.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).
