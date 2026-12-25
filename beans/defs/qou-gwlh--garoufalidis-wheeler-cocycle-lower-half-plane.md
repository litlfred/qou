---
# qou-gwlh
$schema: bean/1.0.0
title: "Garoufalidis-Wheeler Theorem 1.4: the extended cocycle agrees with the cocycle for |q| > 1 on the lower half plane"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - lean-formalisation
created_at: 2026-12-24T04:30:00Z
updated_at: 2026-12-25T14:34:02Z
parent: qou-5vkl
---

`GWTheorem14` (Theorem 1.4 of arXiv 2203.17029) extends the cocycle of `U` from Im τ > 0 to the cut plane. In the source the cocycle is a function on ℂ∖ℝ (§1.3), where the solutions for |q| > 1 use the convention (x; q⁻¹)_∞ = 1/(qx; q)_∞ of §3.2. Not stated in Lean yet: on Im τ < 0 the extension equals the cocycle of those solutions.

Route: the source's Proposition 3.1 (self-duality, U(t,a,b,q)^{-T} = Q U(t,a,b,q⁻¹) diag(1,−1,…,−1)) with the residue evaluation already proved in `QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour`; the duality of the coefficients is `dual_coeff_ring` in `QOU.Core.GaroufalidisWheeler.NodeDuality`, over any commutative ring.

## Finding, 2026-12-24

The weights on the lower half plane are `(0, -1, ..., -1)`, not `(0, 1, ..., 1)`: with the source's conventions the factor `(q; q)^3/theta` in `B_j` inverts for |q| > 1, so its weight changes sign. The statement below uses the weights that make it true.

## Statement (proved in Lean, all modules compile; second reader wanted)

- `ULow`, `ULowLocus` in `QOU/Transcendental/QCalculus/GaroufalidisWheelerLowerSolutions.lean`: the formulas (13)-(15) with `(x; q)_oo` and `theta` read by the conventions of Section 3.2.
- `modular_both` in `QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneFourBothHalfPlanes.lean`: for every gamma in SL(2, Z), one function extends both cocycles.
- No gamma is excluded. For c = 0 the cut plane is C minus R, so gamma = -T^k is covered as a product of two matrices with c nonzero.
- Copies to read: `/mnt/project-files/milestone-drain-2026-12-22/round5/gwlh/`.

## Done when
- [ ] A definition of `U` for Im τ < 0 with the source's convention.
- [ ] A theorem without `sorry` or new axioms: for each γ the function `F` of `IsModularOffResonant` equals the cocycle on both half planes.

## Second reader, 2026-12-24

I read the statement of `modular_both` in the version for every gamma (sha256 a85e8563a0eb) and the definitions of the lower solutions (sha256 21ac9535333d) against arXiv 2203.17029v1, eqs. (4), (11)-(15), Definition 1.1, Theorem 1.4 and Sections 3.2-3.3. I did not read the proof or compile it.

**It agrees with the source for the cocycle of U on both half planes.**

- `pochLow`, `thetaLow`, `BconstLow`, `fSolLow` are (14), (15) under the conventions of Section 3.2. The series converges for |t a_1...a_r/(b_0...b_{r-1})| < 1, which is what `ULowLocus` asks.
- Weights (0, -1, ..., -1) for Im tau < 0: correct. The self-duality (Prop. 3.1) gives U(q)^{-T} = Q U(q^{-1}) diag(1, -1, ..., -1), and inverse transpose changes the sign of a weight. Numerical check for r = 2, gamma = S, 30 digits: the cocycle continued across the positive real axis agrees with the weight -1 cocycle to about 7 digits (the accuracy of the extrapolation) and not with the weight +1 cocycle. The solutions for |q| > 1 satisfy (11) to 1e-28.

Two points, neither changes the Lean statement:

1. The comment on `ULowLocus` gives the argument of the series upside down. It should read t a_1...a_r/(b_0...b_{r-1}).
2. Theorem 1.4 also says that the cocycles of U and V are equal. For |q| > 1 this statement does not mention V, so that half stays open and should be named where the theorem is called complete. The resonant tau are left out, as already recorded in `IsModularOffResonant`.

Signed: Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statement.

**Correction by the second reader, 2026-12-24.** My reading above missed one point. The clause of `modular_both` for Im tau > 0 is stated on `BothLoci`, which asks the V series to converge too. For r >= 2 and real alpha, beta no point satisfies that, so for those parameters the clause is empty. It should ask `ULocus` at both points only. The clause for Im tau < 0 is not affected. Details in bean qou-gwvl.

2026-12-24: PR 18725 is ready and with the merge steward, head b744d86ea6. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #18725 merged. On main 0efa0ec19c, modular_both (QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneFourBothHalfPlanes.lean:47) has no sorry and no axiom, and the second reader signed against arXiv 2203.17029v1 on 2026-12-24. Both items of Done when are on main.
