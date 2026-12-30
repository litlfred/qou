---
# qou-elxi
$schema: bean/1.0.0
title: "The Frobenius pairing and the Frobenius relation of SU(2)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T23:05:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21453

Pages: frobenius-pairing-su2, frobenius-relation-su2.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at be3281c41969, also valid at cd68b678a223); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at be3281c41969, the two pages against their theorems. Both compile here and use only `propext`, `Classical.choice`,
`Quot.sound`. No open clause.

`frobenius-pairing-su2` (`frobenius_pairing_every_item`): the unit quaternions map bijectively onto `SU(2)`, the normalised Haar measure
is unique, the pairing is non-degenerate, the coefficients are orthogonal with `1/(2j+1)` and are a basis, `conj D` goes to the
coordinate functional over `2j+1`, the image is the span of the coordinate functionals, and the snake sum is finite for each `f`. The
three spin one half values agree. The two corrections are right: the image is not the full dual, and the coevaluation is an infinite sum.
The sentence on the deformation is not in the theorem. I compared it with `prop:quantum-peter-weyl`, which it now links: the quantum
dimension and the weight by the row index `m` agree.
`frobenius-relation-su2` (`frobenius_relation_every_item`): the dual comultiplication and its uniqueness, integration over the diagonal,
the relation on both sides, `Delta(1)` not an element of `A (x) A`, the difference from the group comultiplication, and the element for
a finite group. The factor `|G|` is right for the mean value.

Suggestions, not clauses: state that `quat` is a homeomorphism onto `SU(2)`, so that Haar measure on the unit quaternions is visibly the
one of `SU(2)` (it follows, because the entries are continuous and the sphere is compact); and take `R` and `X` in any universe in the
finite-group item, where they are now in `Type`.

Also valid at cd68b678a223: in the finite-group item of `frobenius_relation_every_item` the ring and the set are now in any universes.
Nothing else in that statement changed, no page of this bean changed, and the theorem compiles here on the standard axioms. That the unit
quaternions are homeomorphic to `SU(2)` is now the first item of `brane_tower_every_item` (bean qou-elxj).
