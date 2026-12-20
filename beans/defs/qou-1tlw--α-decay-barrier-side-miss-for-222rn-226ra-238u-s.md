---
# qou-1tlw
$schema: bean/1.0.0
title: 'α decay: barrier-side miss for 222Rn, 226Ra, 238U (S_req > 1, no preformation S ≤ 1 can close it)'
status: todo
type: task
priority: normal
tags:
    - alpha-decay
    - compute-accuracy
created_at: 2026-12-20T11:05:48Z
updated_at: 2026-12-20T11:05:48Z
parent: qou-myts
---

Split from qou-q0gw (2026-12-20). Lean QOU/Nuclear/AlphaPreformationBound.lean: T = T_WKB/S ≥ T_WKB, so S_req = 1.39, 1.55, 2.54 (and 8Be 7.7) put the miss on the barrier side: Q, radius or deformation. Derive the barrier term (one radius law, deformation), no fit.
