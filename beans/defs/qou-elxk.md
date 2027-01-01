---
# qou-elxk
$schema: bean/1.0.0
title: "Existence of a Haar integral"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T23:47:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21457

Pages: haar-integral-hypotheses.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 2f74af4a2257); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 2a34fcd3941f, `haar-integral-hypotheses` against `haar_integral_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

`IsInvariantOn D p` is right: for `x` in `D` it says `p(x_1) x_2 = p(x) 1`, with `Delta x` taken in `D (x) A`. That is a map of right
comodules `D -> K`. The lift `t` exists because `D` is a subcoalgebra, and it is unique because `A` is free over `K`, so the condition is
neither empty nor too strong. Part 5 does mean non-split: a comodule projection of `D` onto `K 1` would be such a `p` with `p(1) = 1`,
and every such `p` has `p(1) = 0`.

Agree: the finite case over a commutative ring and rank one over a field; uniqueness, and kernels as subcoalgebra complements of the line
of `1`, which is the projection in the page; integral if and only if a direct sum of simple subcoalgebras (independent, with supremum
everything); `qSqNum q N` is `[N+1]_{q^2}`, so the shift is right; over a field, `q` not a root of unity gives all `q^n - 1` units; the
cases `q^2 = 1` and `q` a root of unity with `q^2 != 1`. The correction for `q = 1` and `q = -1` in characteristic zero is right.

Open:
1. Second bullet, the sentence on Peter-Weyl. The page has fixed an arbitrary field `k`, and says that for the coordinate algebra of
`SU(2)` the sum of simple subcoalgebras is the Peter-Weyl decomposition. In characteristic `p` this is false: by the last bullet with
`q = 1`, `[p] = p = 0`, so that algebra is not cosemisimple. The linked example is over the complex numbers. Say "over `C`" (or
"in characteristic zero" only if that is what is proved) in this sentence. No change in Lean is needed.

Settled at 2f74af4a2257. Clause 1: the Peter-Weyl sentence now says "over C", which is the case of the linked example. The next sentence
is general again, "the Haar integral of a cosemisimple `A` is the projection onto `k 1`", and that is the item on kernels and complements
together with uniqueness. No Lean file of this bean changed since 2a34fcd3941f, where the theorem compiled here on the standard axioms.
