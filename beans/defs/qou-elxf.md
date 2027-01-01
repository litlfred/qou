---
# qou-elxf
$schema: bean/1.0.0
title: "Hochschild homology in low degrees: one Lean theorem for every claim"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T21:49:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21426

Pages: hochschild-homology-low-degrees.

## Done when
- [ ] The page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at 1aa69728059a); owner card (wording change: the twisted bimodule is 1_A_nu); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at b2a157e00b1c, `hochschild-homology-low-degrees` against `low_degrees_every_item`. The theorem compiles here and uses only
`propext`, `Classical.choice`, `Quot.sound`.

The correction is right: with right action `x . a = x nu(a)` the relations `am - ma` of the coinvariants are `ab - b nu(a)`. It is also
the bimodule of `prop:frobenius-dual-twisted-bimodule`.

Agree: degree zero and the factorisation of traces, the ribbon trace, the character of a representation, the twisted group, the Haar
state (over every ring in which the quantum integers are units; it vanishes on commutators only if `q^2 = 1`), degree one with
`a_0 (x) a_1 -> a_0 da_1`, and the category version. The higher degrees are cited, and the page says so.

One clause:

1. "the Markov trace of the later knot chapters on the Cartan weight centralizer". The theorem proves the trace property on the Hecke
   algebra `H_n(q)`, and no page defines "Cartan weight centralizer". Write "on the Hecke algebras", with a link, or define the
   centralizer and prove the property there.

Outside this bean: `def:hochschild-homology` says that the Hochschild complex computes `Tor` over `A^e` for every algebra over a
commutative ring. The usual theorem (Loday, Proposition 1.1.13) assumes that `A` is projective over `R`. Degree zero, and degree one for
commutative `A`, do not need it. That page should state the condition.

Settled at 1aa69728059a. The page says "Hecke algebras H_n(q)", with a link to the definition, which is what the theorem proves; the Lean
files did not change. `def:hochschild-homology` now assumes `A` flat over `R` for the complex to compute `Tor`, and projective for `HH^2`
as `Ext` to classify deformations; both conditions are right.
