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
updated_at: 2026-12-29T00:00:00Z
parent: qou-s028
---

From the probe in `computations/probes/lorenz_modular_knots/` and the audit `docs/audits/2026-12-27-bring-tilings-lorenz-modular-knots-volume.md` (issue #21080). These are the four hyperbolic Lorenz knots found among the words of length 11 or less. Their Jones polynomials are exact: the Temperley–Lieb Markov trace, cross-checked by a state sum. Their volumes come from SnapPy.

Open question: does the Kashaev invariant of each knot grow at the rate its volume predicts (the KMM volume conjecture)? This needs coloured Jones polynomials, for example via the R-matrix on the positive Lorenz braid. Per `docs/audits/2026-11-27-knot-volume-conjecture.md`, the positive-sum squeeze proof used for 4₁ and the Borromean rings fails for 8₁₈, so check Habiro positivity per knot before reusing that proof. Preregister before running.

## 2026-12-29 result (commit 1ed169fc7d, PR #21095, audit section 5c)

Kashaev invariants computed: N = 2..36 for 12n242, 12n725, 14n6022; N = 2..12 for K5_10. Gates K0-K3 pass. Preregistered fit (N = 10..34): 12n242 -0.38 % / exponent 1.63; 12n725 +0.039 % / 1.49; 14n6022 -1.91 % / 2.00 (exponent outside band); K5_10 not scoreable, not monotone at N = 10. Exploratory N >= 16 refits: all three 3-braid knots within 0.3 %.

Still open (kept open, conjecture-tracking): K5_10 needs a faster 4-strand method to reach N ~ 20; the canonical-lift link K u T (section 5b) has no link Kashaev invariant computed.
