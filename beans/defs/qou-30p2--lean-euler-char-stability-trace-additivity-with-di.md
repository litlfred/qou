---
# qou-30p2
$schema: bean/1.0.0
title: 'Lean: euler-char-stability trace additivity with dim_q(C_n)=0 hypothesis'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:53Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

The narrative of prop:euler-char-stability part (1) now proves trace stability only when each complement C_n in A_{n+1} = A_n (+) C_n is dualisable with quantum dimension 0; in general the trace is additive. The Lean (lifting-and-descent/euler-char-stability.lean) still carries a bare trace_stable field. Replace it with complementDim : N -> R and trace_additive : trace (n+1) = trace n + complementDim n, and give euler_char_stable / euler_char_constant a hypothesis hC : forall n, complementDim n = 0 (proof: rw [trace_additive, hC, add_zero]). Verify with lean-direct once the Mathlib cache is restored. The missing case is a complement of non-zero quantum dimension (e.g. Omega^1 or a non-dualisable T(A_n)), where stability fails.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `QOU.Torsion.trace_id_tower` (the lean.ref) proves tr(id_{A_{n+1}}) = tr(id_{A_n}) + tr(id_{C_n}) for finite free modules, and constancy when every complement has trace 0, as asked.

Read on main at 11ee557d6c; not recompiled here.
