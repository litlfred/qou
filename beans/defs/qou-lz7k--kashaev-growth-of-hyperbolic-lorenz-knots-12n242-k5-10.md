---
# qou-lz7k
$schema: bean/1.0.0
title: 'GAP: Kashaev invariant growth for the hyperbolic Lorenz (modular) knots 12n242, K5_10, 14n6022, 12n725'
status: todo
type: task
priority: normal
tags:
    - volume-conjecture
    - lorenz-knots
    - bring
created_at: 2026-12-28T00:00:00Z
updated_at: 2026-12-28T00:00:00Z
parent: qou-s028
---

From the probe in `computations/probes/lorenz_modular_knots/` and the audit `docs/audits/2026-12-27-bring-tilings-lorenz-modular-knots-volume.md` (issue #21080). These are the four hyperbolic Lorenz knots found among the words of length 11 or less. Their Jones polynomials are exact: the Temperley–Lieb Markov trace, cross-checked by a state sum. Their volumes come from SnapPy.

Open question: does the Kashaev invariant of each knot grow at the rate its volume predicts (the KMM volume conjecture)? This needs coloured Jones polynomials, for example via the R-matrix on the positive Lorenz braid. Per `docs/audits/2026-11-27-knot-volume-conjecture.md`, the positive-sum squeeze proof used for 4₁ and the Borromean rings fails for 8₁₈, so check Habiro positivity per knot before reusing that proof. Preregister before running.
