---
# qou-8tjd
$schema: bean/1.0.0
title: Compare the coinvariant and the concentrated Euler characteristics of Δ_λ for every n
status: completed
type: task
priority: normal
created_at: 2026-12-28T06:52:59Z
updated_at: 2026-12-28T16:17:15Z
parent: 08a2
---

Split from qou-71ma (PR 21241). The a-function cannot select a degree. What remains open is how the Euler characteristic of the coinvariant (graded Springer) grading compares with that of the concentrated grading, with V_λ in degree n(λ), for every n.

## 2026-12-28 06:53Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-8tjd: is the coinvariant Euler characteristic of V_λ ever ±dim V_λ?

Answer (2026-12-28): for every n and every λ with dim V_λ > 1, f_λ(-1) ≠ ±dim V_λ, except λ = (2,2) where f_λ(-1) = 2 = dim. Proved in Lean, `QOU/BraidsAndKnots/FakeDegreeParity.lean`, PR https://github.com/litlfred/qou/pull/21288 (issue #21287). Owner card tap 12:56:11Z "Open it, update remark later". Close the bean when the PR merges.

## 2026-12-28 13:15Z
Answered in litlfred/qou#21288, now with the merge manager: the coinvariant Euler characteristic of V_λ is ±dim V_λ only for λ = (2,2), proved in Lean for every n. Close this bean when the PR merges.



## 2026-12-28 16:17Z: litlfred/qou#21288 merged
Closed.
