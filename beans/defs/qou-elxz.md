---
# qou-elxz
$schema: bean/1.0.0
title: "The SU(2) example of the deformation parameter"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T03:33:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21474

Page: substrate-parameter-su2.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 8960d86265e6); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 8960d86265e6: `ex:aether-parameter-su2`, page substrate-parameter-su2, against `deformation_parameter_every_item`. It compiles here and uses
only `propext`, `Classical.choice`, `Quot.sound`.

Agree. The base change along a ring homomorphism, on the generators; the seven relations; commutative exactly for `q = 1`, and then the coordinate
ring of `SL_2`; the quantum integers at `exp(pi i / N)`, `N >= 3`; the `N - 1` simple objects, the decomposition of every object, the dimensions
`[2j + 1]` for the twist without signs, and modularity. The page names the category, as `def:observable-mtc`. Modularity is proved, in the theorem and in
`prop:observable-mtc-modular`; only the step from a modular category to a topological quantum field theory is cited, and the page says so.

Remark, not a condition: the clauses over every commutative ring are stated for rings in `Type`. The lemmas behind them hold in every universe.
