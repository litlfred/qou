---
# qou-gwlh
$schema: bean/1.0.0
title: "Garoufalidis-Wheeler Theorem 1.4: the extended cocycle agrees with the cocycle for |q| > 1 on the lower half plane"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - lean-formalisation
created_at: 2026-12-24T04:30:00Z
updated_at: 2026-12-24T04:30:00Z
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
