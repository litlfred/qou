# qou-elxe
$schema: bean/1.0.0
title: "Duality, Frobenius pairings, trefoil operators, q-Casimir and Borromean normaliser: one theorem per page"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T21:14:00Z
updated_at: 2026-12-28T21:14:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21420

Pages: observability-duality-degree-one-remark, frobenius-pairing-unique-hypotheses, trefoil-operator-algebra, q-casimir-eigenvalue, f-bor-borromean-observable-normaliser.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2026-12-28 at afac38bfdb3b, one clause open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at afac38bfdb3b, the four pages against their theorems. All four theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`.

Agree, no open clause: `frobenius-pairing-unique-hypotheses` (every commutative ring with 1 different from 0; the non-degeneracy is the
one of `prop:frobenius-pairing-unique`), `trefoil-operator-algebra` (the entries are those of `def:su2-generators`; I checked the
products by hand) and `q-casimir-eigenvalue` (integer weights `2j`, so half-integral `j` is included, and the module of rank `2j+1`).
In `observability-duality-degree-one-remark` both corrections are right: `kd + dk = 1` in positive degree, `kd = 1 - eta eps` in degree
0, and finite dimension for the Lie algebra.

One clause:

1. `observability-duality-degree-one-remark`: "Rigidity together with the non-degenerate Haar pairing gives an isomorphism Ad = Ad^dual on
   each truncation". The theorem takes this isomorphism as a hypothesis, and the page gives no source for it. For the levels `F_n` it is
   item 5 of `thm:aether-filtration`, under the condition that every `q^k - 1` with `k >= 1` is a unit. Link that result with its
   condition and say which object `Ad` is, or write the isomorphism as a hypothesis.

Not read: `f-bor-borromean-observable-normaliser`. The bean names it, but it did not change at this head and was not sent for reading.
