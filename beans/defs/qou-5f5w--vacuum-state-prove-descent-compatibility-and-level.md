---
# qou-5f5w
$schema: bean/1.0.0
title: 'vacuum-state: prove descent compatibility and level-wise fixed-subalgebra rank'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:53Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

prop:vacuum-state now asserts a unique G_q-invariant functional with phi(id)=1, but the proof stays a sketch. (i) tr_n o d_{n+1} = tr_{n+1} is asserted, not derived. (ii) One-dimensionality of A_infty^{G_q} is argued from Hom(1, Ad A)=0 on A only. (iii) An invariant functional need not factor through the fixed subalgebra without a conditional expectation. Also check whether G_q acts trivially on End_C(A_n) (its elements are morphisms of C); if it does, every functional is invariant and uniqueness fails, so the statement needs a different action or algebra.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main by a corrected statement. prop:vacuum-state now takes End(A_0) spanned by the identity and hypothesis (H), and asks for the unique normalised descent-compatible functional, with G_q-invariance as a consequence. `UnitCounitTower.vacuum_state_exists_unique` (the lean.ref) proves existence, normalisation and uniqueness; the vacuum family carries descent compatibility as a proved field, which answers (i). The fixed-subalgebra argument of (ii) and (iii) is no longer used.

Read on main at 11ee557d6c; not recompiled here.
