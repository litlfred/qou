# qou-elwz
$schema: bean/1.0.0
title: "Four remarks in Lean: colour-ratio branch points, Borromean trace expansion, central projections, lifting for central extensions"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2026-12-28T20:05:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21399

Pages: brings-surface/colour-ratio-branch-point, mass-endomorphism/borromean-markov-trace-closed-form-remarks, mass-endomorphism/hecke-baer-star-generic-corollary, lifting-and-descent/yekutieli-lifting-condition-cases.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2026-12-28 at 899b6db599f2, one clause open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 899b6db599f2, the four pages and the two changed sentences against `frobenius_dual_every_item`. The theorem compiles here and
uses only `propext`, `Classical.choice`, `Quot.sound`.

Agree: the three parts of the existence remark, the reading of coefficients, the inverse of `e^-`, and the coefficient table, which I
also recomputed from the multiplication rules. The closures named on the context page are right: the Hopf link, `T(2,4)`, and the
trefoil in `B_2`. The decimals 0.6912, 0.2300 and 3.0 are right. The changed sentences on `frobenius-gram-matrix` and
`knot-operator-bring-action` are right.

One clause:

1. `frobenius-dual-h3` says that the unique dual is `sum c_i (G^(-1))_ij b_j`. The theorem has existence and uniqueness, not the
   formula. Add it: `/mnt/project-files/second-readings/frobenius-dual-formula.lean` compiles, for any `J` with `J G = 1`.

Small, no signature waits on it: the context page says "non-degenerate" for the pairing on the quotient without the condition of the
linked remark, that `(q^4+1)(q^4+q^2+1)` is not a zero divisor. Add "for real q" or the condition.
