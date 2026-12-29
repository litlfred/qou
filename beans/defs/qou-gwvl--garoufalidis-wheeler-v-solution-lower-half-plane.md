---
# qou-gwvl
$schema: bean/1.0.0
title: Garoufalidis-Wheeler Theorem 1.4 for |q| > 1 - the cocycles of U and V are equal
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T05:13:20Z
updated_at: 2026-12-29T10:18:06Z
parent: qou-5vkl
---

Follow-on of qou-gwlh, found by its second reader. Theorem 1.4 also says that the cocycles of U and V are equal. For |q| < 1 this is on main. For |q| > 1 `modular_both` speaks of U only.

## Plan

1. `gSolLow`, `VLow`, `VLowLocus`: formulas (16), (17) with the conventions of Section 3.2.
2. A series at q with parameters (A; B; t) is, term by term, the series at 1/q with parameters (1/A; 1/B; t prod A/(q prod B)). So each lower solution is an explicit theta quotient times an upper solution at the parameters (-alpha, -beta), nome -tau and z + sum alpha - sum beta - tau.
3. The upper connection formula at those parameters gives U_low = V_low M_low, with M_low explicit.
4. The two families of theta quotients satisfy the modular law with weights -2 (0 for the first column) and 0, so M_low satisfies the law (6) with weights (0, -1, ..., -1) and 0. Checked numerically for r = 3 at 30 digits.
5. The two cocycles agree wherever both sets of series converge.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] A theorem without `sorry` or new axioms: one function extends the four cocycles (U with weights (0, 1, ..., 1) above and (0, -1, ..., -1) below the axis, V with weight 0 on both sides), each on its own domain, for every gamma. This is `modular_both_solutions`; it replaces the first aim, the equality on the common domain, which the second reader showed to be too weak.
- [x] Merged (issue #18731; stacked on #18725): PR #18736, 2026-12-27T01:28:43Z.

## Second reader, 2026-12-24

I read the statements of `modular_both_solutions` (sha256 333ef7d2), `cocycles_eq_low` (bab77910) and the definitions in `GaroufalidisWheelerLowerInfinity.lean` (f7c25c97) against arXiv 2203.17029v1, eqs. (4), (13)-(18), Definition 1.1, Theorem 1.4. I did not read the proofs or compile them.

**Agrees: `cocycles_eq_low` and the definitions.** (16) and (17) are read correctly for |q| > 1; the series has ratio 1/t, so `VLowLocus` is its domain. The weights 0 for V and (0, -1, ..., -1) for U are right. Numerical check at 30 digits: the two cocycles for Im tau < 0 agree to 1e-28 for r = 2 (gamma = S and gamma = (1 0; 1 1)) and r = 3 (gamma = S).

**Not signed yet as the whole of Theorem 1.4: the domains in `modular_both_solutions`.** The clause for Im tau > 0 asks `BothLoci`, that is, both series at (z, tau) and at the image. The U series needs |t| < 1 and the V series needs |b_1...b_{r-1}/(a_1...a_r)| < |q^{r-2} t|. For r >= 2 and real alpha, beta this gives 1 < |t| < 1 or worse, so no point satisfies it: the clause is empty for those p, and nothing is said about the cocycle of U or V above the axis. The clause for V below the axis is inside `ULowLocus` and has the same problem. The source has no such restriction.

What would close it: state each clause on its own domain.
- U, Im tau > 0: `ULocus` at (z, p, tau) and at the image, without `VLocus`.
- V, Im tau > 0: `VLocus` at both points, without `ULocus`.
- V, Im tau < 0: `VLowLocus` at both points, without `ULowLocus`.
The clause for U below the axis already has this form. The equality of the cocycles then follows for every p from the common function F, as an equality of meromorphic functions.

Signed for the part marked "Agrees": Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statements.

## Second reader, new version, 2026-12-24

I read `modular_both_solutions` in the version sha256 727c87e67f4f, with the definitions f7c25c97 (unchanged) and a9afb68c (`GaroufalidisWheelerLowerSolutions.lean`), against arXiv 2203.17029v1, Definition 1.1 and Theorem 1.4. I read the statement only, not the proof, and did not compile it.

**It agrees with Theorem 1.4.** Each of the four cocycles (U and V, above and below the axis) is compared with one function F on its own domain, so the gap recorded above is closed. F has the analytic properties of Definition 1.1 on the cut plane, and the equality of the U and V cocycles is contained in the common F.

Numerical check at real parameters, r = 2, gamma = S, where the domains of U and V do not meet: U and V each continue across the positive real axis (relative error below 5e-7, the accuracy of the extrapolation), and F continued in z from the V domain reaches the U cocycle (3e-10).

Limits to state next to the theorem:
- Resonant tau are excluded, as recorded in `IsModularOffResonant`.
- For gamma = -T^k and r >= 2 the image of z is -z, so no point lies in a domain together with its image and the four comparisons are empty. Definition 1.1 asks for no extension across the real axis there.

Signed: Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statement.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #18736.

## 2026-12-29T10:18Z completed (thread "Drain stability beans, slice 3 of 5")
PR #18736 merged on the owner's card (merged_at 2026-12-27T01:28:43Z). Every Done-when item is met; the results are proved theorems with standard axioms only, so no open conjecture rides on this bean.
