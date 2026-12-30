---
# qou-elwy
$schema: bean/1.0.0
title: "Quantum dimension of the regular representation: generating function, finite part in every coordinate, zeta value in Lean"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21397

Page: brings-surface/euler-characteristic-of-the-regular-representation.

## Done when
- [ ] One Lean theorem states every claim of the page, with the coordinate named.
- [ ] Second reading (signed 2026-12-28 at 7f09d1b75587); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 899b6db599f2, the page against `regular_representation_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

`IsLaurent P e a b` says what the page means. With `w = s e(s)` and `e(0) = 1` it reads `P(s)/s = a/w + b + w g(s)`, so `a/w` is the
polar part and `b` the value of the rest at `w = 0`; `coeffs` shows that `a` and `b` are determined.

Agree: divergence, the generating function and its convergence, the two corrected statements (the pole at `q^(-2)`, the dependence
on the coordinate), the three coordinates, every prescribed value, and the zeta value. I recomputed 22.9, 2.011 and 1.2247.
Peter-Weyl and the Euler characteristic of the three-sphere are standard and are used as such.

One clause:

1. Two statements on the page are not in the theorem: that the poles are simple and are exactly `q^(-2)`, `1`, `q^2` (Lean has only a
   zero of the denominator at `q^(-2)`), and, for real `q > 1`, that `-1/u^2 = -6` exactly when `u^2 = 1/6` while `1/u^2` is positive.
   `/mnt/project-files/second-readings/regular-representation-poles.lean` proves both and compiles.

Small, no signature waits on it: the author note cites `QOU/Information/DimqRegularisationIdentities.lean`; the file is in
`QOU/InformationTheory/`.

Settled at 7f09d1b75587, no open clause. I read the difference from 899b6db599f2. The theorem now has the three simple poles and the
condition for the value -6, both for real `q > 1`. It compiles here on the standard axioms only. The path in the author note is right.
The proof of the new part is Lean that I supplied, so there I am not an independent author; Lean checks it.
