---
# qou-88te
$schema: bean/1.0.0
title: Fix the strand count in def:derived-atom (H_A(q) vs H_{3A}(q) and H_{A+Z}(q))
status: completed
type: task
priority: normal
created_at: 2026-12-27T23:47:10Z
updated_at: 2026-12-28T03:41:00Z
parent: qou-uisz
---

Split from qou-tn6f (PR 21033). def:derived-atom writes H_A(q), but the nuclear core is B_K in H_{3A}(q) and the neutral atom lives in H_{A+Z}(q). Fix the definition and carry the correct strand count through every block and Lean declaration that uses it.

## 2026-12-27 23:47Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



## 2026-12-28 03:41Z: litlfred/qou#21118 merged
The derived atom now lies on 3A+Z strands, with the symbol 𝒜^der(Z,N). Closed.
