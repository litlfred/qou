---
# qou-hlr1
$schema: bean/1.0.0
title: 'Prove Hermite–Lindemann for e^{ix}, x rational, in Lean (named hypothesis HermiteLindemannRat)'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T19:38:00Z
updated_at: 2026-12-22T19:38:00Z
parent: qou-pcit
---

`QOU.QBeta.EigenphaseNoGo.HermiteLindemannRat` (lean/QOU/Transcendental/QBeta/EigenphaseAlgebraicNoGo.lean) is a cited theorem kept as a named hypothesis: e^{ix} is transcendental for every rational x other than zero. `no_rational_matrix_with_eigenphase` depends on it.

## Done when

The named hypothesis is a theorem (no sorry, no new axioms) and `no_rational_matrix_with_eigenphase` has a form without it.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7). Route: Mathlib's `LindemannWeierstrass.exp_polynomial_approx` and the integrality of g(β) + g(−β) for β² rational.
