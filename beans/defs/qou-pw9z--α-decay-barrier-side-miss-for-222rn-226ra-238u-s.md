---
# qou-pw9z
$schema: bean/1.0.0
title: 'α decay: barrier-side miss for 222Rn, 226Ra, 238U (S_req > 1; no preformation S ≤ 1 closes it)'
status: todo
type: task
priority: normal
tags:
    - alpha-decay
    - compute-accuracy
created_at: 2026-12-20T11:06:00Z
updated_at: 2026-12-22T11:56:26Z
parent: qou-myts
---

Split from qou-q0gw (2026-12-20). Lean QOU/Nuclear/AlphaPreformationBound.lean: T = T_WKB/S ≥ T_WKB, so S_req = 1.39, 1.55, 2.54 (8Be 7.7) put the miss on the barrier side: Q, radius or deformation. Derive the barrier term (one radius law, deformation), no fit.

_2026-12-22T11:54:28Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — duplicate merge (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Duplicate `qou-1tlw` merged in and scrapped.** Its body is the same as this bean's up to wording (quoted on `qou-1tlw`), and it had no notes beyond its claim. This is the one bean for the question, as `qou-q0gw` line 67 names it. Released to `todo`.
