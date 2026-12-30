---
# qou-elxh
$schema: bean/1.0.0
title: "Descent and jets on the tangent group of SU(2); the dagger of a twisted antipode"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T22:23:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21437

Pages: descent-involution-su2, descent-eigenspaces-su2, descent-lemma-su2, jet-prolongation-su2, involutive-structure-example.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at ea816f14097c, also valid at be3281c41969); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at ea816f14097c, the five pages against the four theorems. All four compile here and use only `propext`, `Classical.choice`,
`Quot.sound`. No open clause.

`descent-involution-su2` and `descent-lemma-su2` (`descent_every_item`): the left-invariant derivations are exactly the `D_(X,Y)`, with
the bracket of the semidirect product and the values on the base and on the forms; I checked the sign of `D_(X,Y)(omega_a)` against the
group law by hand. The descent projection, its kernel, idempotence, the failure to be a derivation unless `X = 0`, the composites and the
equivariance agree.
`descent-eigenspaces-su2` (`eigenspaces_every_item`): dimensions 6, 3 and 3, the subalgebra, the abelian ideal, the weights and the two
copies of the spin-one representation agree. The average over the torus is stated for every linear map that is invariant under the torus
and fixes the invariant vectors; the average is such a map, so this covers the page.
`jet-prolongation-su2` (`jet_every_item`): the invariant basis, the polynomial algebra, the jets of rank 4, the Hopf structure on forms
and on points, and no nonzero left or right integral over a ring that contains the rational numbers.
`involutive-structure-example` (`dagger_every_item`): holds for every functional in place of the integral. The law `S S = theta` for the
coend is cited on the page.

The theorems are about the coordinate ring of `SL_2` over a commutative ring. Over the complex numbers this is the coordinate algebra of
`SU(2)` by definition, and the pages now say so. The sentence on the induced fibre functor in the jet page describes the construction
and is not in the theorem; I read it as exposition.

Suggestion, not a clause: add to `eigenspaces_every_item` that a map `E` as in its last item exists, so that the item is visibly not
vacuous. The map given by the formula is one.

Also valid at be3281c41969: `eigenspaces_every_item` has one new item, that a linear map with the two properties of the torus average
exists. Nothing else in that statement changed, no page of this bean changed, and the theorem compiles here on the standard axioms.
