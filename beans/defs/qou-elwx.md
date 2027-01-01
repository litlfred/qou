---
# qou-elwx
$schema: bean/1.0.0
title: "Frobenius dual on three strands: existence, uniqueness and coefficients in Lean, and corrected wording"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21396

Pages: mass-endomorphism/frobenius-dual-h3, frobenius-dual-h3-remark, frobenius-gram-matrix-context, frobenius-gram-matrix-table2-data.

## Done when
- [ ] One Lean theorem says when the dual exists, how unique it is and which coefficients it reads.
- [ ] Second reading (signed 2026-12-28 at 7f09d1b75587); owner card (wording changes); merged.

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

Settled at 7f09d1b75587, no open clause. I read the difference from 899b6db599f2. The theorem now has the formula of the dual, for any
`J` with `J G = 1`, and the context page says "non-degenerate for real q other than 0". It compiles here on the standard axioms only.
The proof of the new part is Lean that I supplied, so there I am not an independent author; Lean checks it.
