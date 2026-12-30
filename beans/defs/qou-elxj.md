---
# qou-elxj
$schema: bean/1.0.0
title: "The tangent tower of SU(2)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T23:21:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21455

Pages: recursive-brane-tower-su2.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 5b9919dede4c, also valid at 41becc40f596); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at cd68b678a223, `recursive-brane-tower-su2` against `brane_tower_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: level 0 (the matrix-coefficient map is injective with image `A_0`, commutes with left and right translation, and the summands are
irreducible of dimension `n + 1` and orthogonal); level 1 (the free invariant forms, their span as a copy of `V(2)` under right
translation, `A_1 = A_0 (x) Sym`, the jets of rank 4); the decomposition of `Sym^d`, where the page's `V_{d-2k}` is `V(2(d-2k))` in Lean,
of dimension `2(d-2k) + 1`; the ranks `3 * 2^n` and the `3 (2^n - 1)` variables, so 3 + 6 = 9 at level 2; and that no step is onto. A
decomposition under all of `SL_2(C)` is one under `SU(2)`. Both wording changes are right.

One clause:

1. `A_n = O(T^n SU(2))`. The item gives, for each algebra `B` separately, some isomorphism between the points of `A_{n+1}` over `B` and
   the points of `A_n` over the dual numbers of `B`. That does not say that `A_{n+1}` represents the tangent group: for this the
   isomorphisms must be natural in `B`. The proof uses `TangentGroup.pointsEquiv`, which is explicit. State the item with a family of
   isomorphisms that commutes with every algebra map `B -> B'`, and preferably that setting the dual number to 0 gives the point of `A_n`
   under `towerIncl`.

Settled at 5b9919dede4c. Clause 1: the item now gives, for each `n`, one family of group isomorphisms for all `B`. The part without
`epsilon` is the point composed with `towerIncl`, the `epsilon` part is the point composed with the universal derivation, and the family
commutes with every algebra map `B -> B'`. So `A_{n+1}` represents the tangent group. Nothing else in the statement and no page changed
since cd68b678a223. The theorem compiles here on `propext`, `Classical.choice`, `Quot.sound`.

Also valid at 41becc40f596: between the two commits only the auxiliary lemma `forms_dual` (now without `DecidableEq`) with its two helper
lemmas, and attestations, changed. `brane_tower_every_item` compiles here on `propext`, `Classical.choice`, `Quot.sound`.
