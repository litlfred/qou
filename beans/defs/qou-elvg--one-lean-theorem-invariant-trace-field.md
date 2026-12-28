---
# qou-elvg
$schema: bean/1.0.0
title: "One Lean theorem stating every item: five pages (invariant trace field, Garoufalidis-Wheeler, figure-eight Wronskian, Lambda-Sigma, infinitesimals)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T04:16:00Z
updated_at: 2026-12-28T07:40:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21174. Pages shape-field-is-invariant-trace-field, garoufalidis-wheeler-modularity-on-generators, ggm-figure-eight-wronskian-all-indices, lambda-sigma-diquark-commutant-and-borromean-ratio, infinitesimal-relaxations-collapse.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over an ordered commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 1db31c0c22); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

**Signed at 1db31c0c22, without a clause.** I read the five pages, their proofs, the five theorems and the definitions they use. I compiled the changed files, the sidecar, the two files that import the changed ones (`WeightedSummable`, `GaroufalidisWheelerCutPlane`) and the imports that belong to this repository, 38 files, without an error. I did not compile `QOU.lean`. The five theorems use only `propext`, `Classical.choice`, `Quot.sound`.

- **Shape field, items 1 to 4.** The hypotheses are those of the page: invariance for item 1, cusps for item 2, both for item 3, and for item 4 a non-empty connected family with pairings from any set `S`. `invClosure` is the generated subfield when `R` is a field. A parabolic element is given through its square, which agrees with the page because the characteristic is not 2.
- **Shape field, item 5.** `2w - 1` is a root of `X² + 3`, which is proved irreducible, and `w` and `2w - 1` generate the same subring because `2` is a unit. The map from `ℚ[X]/(X² + 3)` is injective and its image is the invariant trace field, so for `K = ℂ` this is `ℚ(√-3)`.
- **Shape field, item 6.** `1 - u` is a root of `X³ - 2X² + 3X - 1`. The Lean field has degree 3 and Mathlib's `NumberField.discr` equal to -23, and its image is the invariant trace field. So Lean proves the discriminant of the field, not only that of the polynomial, and removing the last Scope sentence is right. I recomputed the discriminant of the page's polynomial `X³ - X² + 2X - 1`: 36 - 4 + 4 - 32 - 27 = -23. The added proof step is correct: the discriminant of the polynomial is the discriminant of the field times a square of an integer, and -23 is squarefree. The number-field parts need `ℚ` in `R`; the page states them for `K = ℂ` only, so this fits.
- **Finite surreals.** A finite element that is not infinitesimal has `|x| ≥ ε` for a real `ε > 0`, so its inverse is bounded by `1/ε` and is finite. An infinitesimal is not a unit because the standard part is a ring homomorphism that sends it to 0. If `x` and `1 - x` were both infinitesimal, 1 would be. So the ring is local and its maximal ideal is exactly the infinitesimals, which is the ideal in item 1. This holds for every `SurrealBase`, not only for the surreal numbers. Items 2 and 3 are as on the page. In item 4 Lean takes any equivalence relation on the group with one element in place of the Kazhdan-Lusztig cells. That is more general and enough, since the page uses only that the cells partition the group.
- **Modularity on generators.** The listed inclusions, the closure rules for "regular" and the excluded lower row `(0, -1)` are the same in the page and in Lean. The action is a real group action.
- **Figure-eight Wronskian.** All five items, both values of `s`, the convergence, the matrix form of the symmetry, the failure of the printed form when `4 ≠ 0`, and the comparison with the power series for `m ≥ 0` are in the statement. The basis remark follows from the last part of (5) when 2 is a unit.
- **Diquark commutant.** The matrices are those of the page, `V σ₂ = σ₁` is proved from `q q⁻¹ = 1`, and items 1 and 2 do not assume that relation, as on the page. The statement concerns matrices only and compares nothing with a measured value.
- Merged, PR #21196.
