---
# qou-ksu3
$schema: bean/1.0.0
title: "Prove Suslin's theorem: K_3^ind(R) ⊗ ℚ ≅ B(R) ⊗ ℚ for commutative rings with general position"
status: todo
type: task
priority: normal
tags:
    - lean
    - surreals
created_at: 2026-12-26T00:00:00Z
updated_at: 2026-12-26T00:00:00Z
parent: qou-c6tz
---

Split off from qou-c6tz. The objects are in Lean: `KTheory.RationalKInd R 3`, `KTheory.levelToInd R 3 2`
(`MathlibExt/RationalKIndecomposable.lean`), `BlochGroup₂ R` and
`MathlibExt.PlaneConfiguration.blochMap : H_3(GL_2(R); ℤ) → P(R)` with values in the Bloch group
(`MathlibExt/PlaneConfiguration.lean`). Suslin (1991) is cited by `conj:depth-2-identification-bloch-suslin`.

## Done when
There is a `ℚ`-linear equivalence `RationalKInd R 3 ≃ ℚ ⊗ BlochGroup₂ R` that takes `levelToInd R 3 2 x` to the
image of `blochMap x`, for commutative rings with general position (infinite residue fields, finitely many maximal
ideals), with standard axioms only. The four steps, all over `ℚ`:

1. `blochMap` is surjective onto `B(R) ⊗ ℚ`.
2. The kernel of `blochMap` is the image of `H_3` of the diagonal torus of `GL_2(R)`. Use alternating chains: with
   ordered chains there is an extra term `Λ²Rˣ` from pairs of points, which only a higher differential kills.
3. `blochMap` extends to `H_3(GL_N(R))` for all `N`, additively for the block sum and zero on `GL_1(R)`
   (Goncharov's formula on affine flags is a candidate).
4. `H_3(GL_2(R))` and the decomposable classes span `H_3(GL(R))` (Nesterenko-Suslin: configurations of vectors in
   general position in `R^3`).
