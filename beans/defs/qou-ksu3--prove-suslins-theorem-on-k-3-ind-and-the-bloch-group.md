---
# qou-ksu3
$schema: bean/1.0.0
title: 'Prove Suslin''s theorem: K_3^ind(R) ⊗ ℚ ≅ B(R) ⊗ ℚ for commutative rings with general position'
status: completed
type: task
priority: normal
tags:
    - lean
    - surreals
created_at: 2026-12-26T00:00:00Z
updated_at: 2026-12-27T11:39:21Z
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

## 2026-12-26 — a proof plan with one spectral sequence for all N (not yet checked in Lean)
Homology is rational. `A = Rˣ`, `G_N = GL_N(R)`, `T` the diagonal torus of `G_2`. For each `N` let `C_k` be the
alternating chains on `k` lines of `R^N` in general position (lists of vectors, modulo rescaling of a vector and modulo
`sign`), and `Z_k` the cycles. `C_* → ℚ` is exact by general position.

**Vanishing.** `H_q(G_N; C_k) = 0` for all `q` if `k = N + 1` (the stabiliser is central and a transposition acts as `-1`),
and for `q < k - 1` if `k ≤ N` (a class of `A^k × G_{N-k}` of degree `q` is a sum of classes with two trivial
coordinates in `A^k`, and their transposition acts as `-1`). The homology of a parabolic is that of its Levi part.

**N = 2** (steps 1 and 2). `C_3` is acyclic, so `H_1(Z_2) = H_0(Z_3) = P(R)`. The map `H_1(C_2) → H_1(C_1)` and the map
`H_2(C_2) = H_2(T)^{-σ} → H_2(C_1) = H_2(T)` are injective. So `H_3(G_2) / H_3(T) = ker(λ : P(R) → H_2(T)_σ)`, and `λ`
takes values in one copy of `Λ²A`. `λ` is natural in `R`, and `[x]` comes from `ℤ[x, 1/x, 1/(1-x)]`, whose units have rank
two, spanned by `x` and `1 - x`. So `λ[x] = c · x ∧ (1 - x)`, and `B(R) ⊆ ker λ` whatever `c` is. With
`PlaneConfiguration.blochMap_mem` this gives `H_3(G_2) / H_3(T) = B(R)`.

**N ≥ 3, surjectivity** (step 4). By the vanishing, `H_3(G_N)` is the image of `H_3(G_1 × G_{N-1})`, which is
decomposable plus `H_3(G_{N-1})`.

**N ≥ 3, injectivity** (step 3). Define `F_N : H_3(G_N) → B(R)` by `F_{N-1} ∘ pr₂` on `H_3(G_1 × G_{N-1}) = H_3(C_1)`. It is
well defined if it is zero on `H_3(Z_1)`. By the vanishing only `C_2` and `C_3` contribute (`H_2(C_3) → H_2(C_2)` is
injective; on `H_3(C_2)` the two faces cancel), and for `N = 3` also five lines in `R^3`: there the value is the
alternating sum of the cross-ratios of four of the lines projected from the fifth, which is zero by the dual
five-term relation.

## 2026-12-26, 23:05Z, claimed
Claimed by the thread "Prove Bloch group and Borel regulator results", assigned by "Drain the milestone backlogs".
https://claude.ai/code/session_01Qmmkt9PdEQ9PEGgumienYD
Slices, one PR each: (a) alternating chains on lines and the vanishing of their homology; (b) N = 2, the kernel and
image of the Bloch map; (c) surjectivity from GL_2; (d) the extension to GL_N and the theorem.

## 2026-12-27, all four steps proved in Lean, not yet on main
`SuslinTheorem.suslinEquiv R : RationalKInd R 3 ≃ₗ[ℚ] ℚ ⊗ BlochGroup₂ R` and `SuslinTheorem.suslinEquiv_levelToInd` (integral
classes of `GL₂(R)` go to `1 ⊗ blochMap x`), for `[CommRing R] [ManyUnits R] [DecidableEq R]`; `ManyUnits` holds for finitely
many maximal ideals with infinite residue fields. Axioms: `propext`, `Classical.choice`, `Quot.sound`. The strangler
ratchet against main `2ae30659f3` is clean. 39 new files in `MathlibExt`, with copies in
`/mnt/project-files/bloch-group-drafts/`. They go up as four pull requests in order, after #20267 and after an owner card:
1. lines in general position and their homology; 2. the Bloch map on `GL₂` and its kernel; 3. `K_3^ind` comes from `GL₂`;
4. the Bloch map on all `GL_N`, additivity, and the equivalence.

## 2026-12-27, done
On main in four pull requests: #20380, #20414, #20442, #20457 (merge `f643c3b666`). Issue #20328 closed.
`KTheory.RationalKInd R 3` is by definition `H_3(GL(R); ℚ)` modulo block sums and the classes of `GL_1(R)`.



## 2026-12-27 05:44Z closed
On main via litlfred/qou#20380, #20414, #20442 and #20457; the main result is SuslinTheorem.suslinEquiv (MathlibExt/SuslinTheorem.lean).
Caveat: K_3^ind(R) ⊗ Q is defined there as H_3(GL(R); Q) modulo block sums and the classes of units. Its agreement with K_3 modulo Milnor symbols is not proved; an owner card asks whether to prove it next.



## 2026-12-27 11:39Z caveat resolved
The match of K_3^ind with K_3 modulo Milnor symbols is merged in litlfred/qou#20510.
