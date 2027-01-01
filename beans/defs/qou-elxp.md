---
# qou-elxp
$schema: bean/1.0.0
title: "The p-adic model"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:48:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21464

Pages: p-adic-realisation.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 5bc7a8895282); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 5bc7a8895282, `p-adic-realisation` and `base-field-independence` against `p_adic_every_item`. The theorem compiles here and uses only
`propext`, `Classical.choice`, `Quot.sound`.

Item 1 is right, and it needs no division: the recursion `[k+1][k+2] g(zeta^{k+1}) = -q [k+1]^2 g(zeta^k)`, up to a power of `q`, has a
unit on the right by induction, and a factor of a unit in a commutative ring is a unit. The page states the same recursion with one factor
`[n]` taken out, which is a unit by the previous step. The value `(-q)^n / [n+1]` satisfies it.

Agree: no integral over a ring with a homomorphism to a finite nonzero ring, so none over `Z`, `Z_p`, `Z[q, q^{-1}]` or a finite field; the
case of a field of characteristic zero, with `q = 1` and `q = -1` included; the model over `Q_p` for `q = s^2`, `s` no root of unity, and
`s = p`; the valuations `n |v(q)|`, also for `v(q) < 0`, where `[n+1]` has valuation `2 n v(q)`; and that the values are unbounded when
`v(q) = 0`. That a quantum integer is zero in a finite ring is a step of the proof (`exists_qSqNum_zero_of_finite`). The correction, that
the model is the category of comodules and not of `F`-isocrystals, is right.
