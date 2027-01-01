---
# qou-elxr
$schema: bean/1.0.0
title: "Colour-invariant classes in the first cohomology of Bring's surface"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:03:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21466

Pages: rem-colour-invariant-h1-vanishes.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 2b8cfa82d975); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 2b8cfa82d975, `rem-colour-invariant-h1-vanishes` against `colour_invariant_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: `H1 R` is the cellular cohomology of Bring's regular map with the action of `S_5` on darts, and item 1 identifies it with two copies of
`W (x) sgn` when 30 is a unit. The three pieces of item 2 are those of the page: on `S_2 x S_3` the module `W` is the standard piece of
`S_3`, the trivial character and the sign of `S_2`; the twist by the sign gives, with standard `(x)` sign isomorphic to standard, the
standard piece with the sign of `S_2`, the product of the signs, and the sign of `S_3`. No piece is trivial on `S_3`, since 2 is a unit.
Item 3 is for every three coordinates, by conjugation. The direct check on the page is right: `(23)` and `(34)` together reach every
coordinate but the third, and that one is zero because the sum is zero. Item 4 is the statement on periods: an invariant functional is zero by
averaging, which needs 6 to be a unit. The slot assignment stays a hypothesis on the page, and nothing here proves it.
