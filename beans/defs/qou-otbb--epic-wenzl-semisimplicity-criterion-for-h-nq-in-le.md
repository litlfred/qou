---
# qou-otbb
$schema: bean/1.0.0
title: Wenzl semisimplicity criterion for H_n(q) in Lean — residue-semisimplicity bridge for conj:qou-p-neq-np
status: completed
type: feature
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T01:32:15Z
updated_at: 2026-12-22T15:59:00Z
parent: qou-rtxm
---


Former title (before 2026-10-04, when this became a story under a programme epic): EPIC: Wenzl semisimplicity criterion for H_n(q) in Lean — residue-semisimplicity bridge for conj:qou-p-neq-np


## Round 56 Progress (lane-e667)
- **PR:** https://github.com/litlfred/qou/pull/8241 (`f5d60a0cc755a36459696dc679eebd3728acc344`)
- **Module:** `QOU.Foundations.SymplecticAtomicityWenzlSemisimplicity` (`folio/quantum-observable-universe/lean/QOU/Foundations/SymplecticAtomicityWenzlSemisimplicity.lean`), wired into `QOU.lean`.
- **Theorems:** `wenzlBranch_step_id`, `wenzlBranch_eq_mul_pred`, `wenzlBranch_ratio`, `chebyshevU_rec`, `wenzlIdempotentCoeff_cleared_identity`, `wenzl_trace_recurrence_cleared` — proving Wenzl / Jones-Wenzl projector trace branching recurrence and Chebyshev quantum dimension `[n+1]_q = U_n(d/2)` recurrence over any `CommRing R`.
- **Status:** Kept at `in-progress` pending Merge Manager merge and full dependency verification.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

- 2026-12-22 (lane A drain), main 9676a20141: the generic direction is on main: `BraidKnotOctonion/HeckeCarrierSemisimple.lean:41` `isSemisimpleRing_iwahoriHecke_sq` (any char-0 field, q ≠ 0 not a root of unity, every n) and `QOU/Transcendental/BraidKnotOctonion/HeckeCarrierSemisimpleReal.lean:37` (Q > 1). The full Wenzl criterion (the root-of-unity side) is still a cited class, `MathlibExt/PNeqNpEquivalence.lean:251` `class WenzlCriterion`. Still todo.


- 2026-12-22 drum thread: closed with evidence. On main (8e2a805994a), `QOU.SchurWeyl.isSemisimpleRing_hecke_generic` (BraidKnotOctonion/HeckeSemisimpleGeneral.lean:88) proves H_{n+1}(q) semisimple for every n, over any char-0 field with q ≠ 0 not a root of unity. It uses no cited class and goes through heckeWedderburn. The cited `WenzlCriterion` (MathlibExt/PNeqNpEquivalence.lean:251) is discharged by `wenzlCriterion_of_one_lt` and `semisimple_of_one_lt_unconditional` (BraidKnotOctonion/HeckeSemisimpleReal.lean). PR #17274 (merged today) adds the ring form: `seminormal_irreducibles`, where H_{n+1}(q) ≅ Π_λ End(V_λ) under GenericUnits. Not done: the converse direction (non-generic ⇒ not semisimple). The bridge class does not need it.
