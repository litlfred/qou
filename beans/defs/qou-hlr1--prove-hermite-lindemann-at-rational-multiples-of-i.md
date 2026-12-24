---
# qou-hlr1
$schema: bean/1.0.0
title: 'Prove Hermite–Lindemann for e^{ix}, x rational, in Lean (named hypothesis HermiteLindemannRat)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T19:38:00Z
updated_at: 2026-12-22T20:34:20Z
parent: qou-pcit
---

`QOU.QBeta.EigenphaseNoGo.HermiteLindemannRat` (lean/QOU/Transcendental/QBeta/EigenphaseAlgebraicNoGo.lean) is a cited theorem kept as a named hypothesis: e^{ix} is transcendental for every rational x other than zero. `no_rational_matrix_with_eigenphase` depends on it.

## Done when

The named hypothesis is a theorem (no sorry, no new axioms) and `no_rational_matrix_with_eigenphase` has a form without it.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7). Route: Mathlib's `LindemannWeierstrass.exp_polynomial_approx` and the integrality of g(β) + g(−β) for β² rational.

2026-12-22 20:35Z: proved. `Complex.transcendental_exp`, `Real.transcendental_pi`, and Baker's theorem for rational coefficients (`Real.transcendental_rat_add_sum_log`). The assumptions HermiteLindemannRat, PiTranscendental and BakerRationalLogs are gone from their users. Waits for an owner card, together with qou-kzs1, qou-mfs1 and qou-hxg1. Patch: milestone-drain-2026-12-22/round5/hermite-lindemann.

Merged to main in PR 17695.

2026-12-22: merged to main in PR 17695.
