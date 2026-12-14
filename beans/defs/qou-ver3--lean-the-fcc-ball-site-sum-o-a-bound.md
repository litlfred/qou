---
# qou-ver3
$schema: bean/1.0.0
title: 'Lean the FCC ball site-sum O(A) bound (FccBallSiteSumBound)'
status: todo
type: task
tags:
    - lean
    - observations
    - coulomb
created_at: 2026-12-14T23:09:38Z
updated_at: 2026-12-14T23:09:38Z
---

The proposition `prop:fcc-site-sum-ball-limit` (issue #14462) is proved in prose. Its Lean,
`QOU/Transcendental/Nuclear/FccBallCoulombLimit.lean`, proves the limit `c_E(A) → c_fcc` and the
`A^(−2/3)` rate from the bound `|S_A − (3/5)A²/ρ_A| ≤ K·A`, which is the premise class
`FccBallSiteSumBound` (no instance). Owner card 2026-12-14 chose this split.

Needed for an instance: (1) Newton's shell theorem / the uniform-ball energy (3/5)Q²/R in Mathlib terms;
(2) the cell (rhombic dodecahedron) facts: volume 2, circumradius 1, cubic symmetry, and the vanishing
of the quadratic term of a harmonic average; (3) the shell estimate. Also open: the A^(−2/3) coefficient
5M/3 (FCC Wigner-lattice Madelung constant), which needs the surface term to be o(A).

## Done when
`FccBallSiteSumBound` has a sorry-free instance with no measured input, and the block's status note says so.
