---
# qou-ver3
$schema: bean/1.0.0
title: 'Lean the FCC ball site-sum O(A) bound (FccBallSiteSumBound)'
status: completed
type: task
tags:
    - lean
    - observations
    - coulomb
created_at: 2026-12-14T23:09:38Z
updated_at: 2026-12-15T14:21:00Z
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

## Progress 2026-12-15 (branch claude/project-thread-cdm2aq)
Instance done on the branch, sorry-free, axioms propext/Classical.choice/Quot.sound, per-theorem audit
debt 0: `FccBallSiteSumBound ℝ π (1/√m)` in `QOU/Transcendental/Nuclear/FccBallSiteSumBound.lean`
(`fccBall_siteSum_bound`, K = 5(52·17·32⁴ + 740π)). Route (owner card 2026-12-15, cube cross): Newton's
ball potential (`NewtonBallPotential.lean`), cube cross as a measure (`FccCubeCrossMeasure.lean`), pair
multipole (`FccPairMultipole.lean`, Core `FccCrossMultipole.lean` with the exact 19/480 term); the
sup-norm shell count is inside the main file. Block status note updated. Waiting on the owner's go for the math PR;
complete this bean when it merges. Still open, separately: the A^(−2/3) coefficient 5M/3.


Merged in PR #14748 (2026-12-15).
