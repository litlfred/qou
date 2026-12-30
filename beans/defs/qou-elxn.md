---
# qou-elxn
$schema: bean/1.0.0
title: "Compatibility of the braid action with the lifting theorem"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:38:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21462

Pages: braid-lifting-compatibility.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at b68361b3fc6b); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at f2dac49ba7ae, `braid-lifting-compatibility` against `braid_lifting_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: naturality for every morphism, so for `l_n` and for `r_n`; the tensor powers intertwine every braid (`k = n + 1` strands); the
action on the lower level from the action on the next one; the maps into the limit intertwine the actions, for every colimit. The
sentence on uniqueness is item 5: the diagram over the natural numbers is filtered, "preserves direct limits in each variable" is the
two hypotheses on `tensorLeft` and `tensorRight`, and uniqueness is for each braid among all endomorphisms, which is stronger than among
actions. The correction from `A_infinity` to its tensor powers, and the condition that the limit exists in `C`, are right.

Open:
1. "As the tensor product of modules does" is not in the theorem. It is true, and short: over a commutative ring `R`, `tensorLeft W` on
`ModuleCat R` is a left adjoint (`ihom.adjunction W`), and `tensorRight W` is isomorphic to it by `BraidedCategory.tensorLeftIsoTensorRight`.
Both statements compile here for diagrams over the natural numbers. Add them as an item.

Settled at b68361b3fc6b. Clause 1: item 6 states, for modules over every commutative ring, that the tensor product preserves colimits in
each variable, for the same small shapes as item 4. The theorem compiles here on `propext`, `Classical.choice`, `Quot.sound`.
