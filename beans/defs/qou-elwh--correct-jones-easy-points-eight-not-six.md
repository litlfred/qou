---
# qou-elwh
$schema: bean/1.0.0
title: "Correct the easy points of the Jones polynomial: eight, not six"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T14:10:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21298

Pages: jvw-tractable-orders; skein-transseries-grade-and-counting-decision-barrier; qou-p-neq-np; p-vs-np-framing-intro. Lean: JonesTractableOrdersSets, QouPNeqNp.

## Done when
- [ ] Every place names the eight points of [jaeger1990, section 6] and the right order sets, with one Lean theorem.
- [ ] Second reading (signed 2026-12-28 at e67502bb3a, on 1 clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at e67502bb3a: the page on the easy points with its proof, item 3 of the skein-transseries page with its proof, the changed sentences of the two pages on P versus NP, and the changed Lean statements. The changed files and everything they import were compiled here without errors (oleans reused only for byte-identical files, all sources equal the commit). Each theorem depends only on propext, Classical.choice and Quot.sound.

**The sets.** `jvw_tractable_orders_every_item` states what the page and the proof say: the eight points, their orders, `t⁴ = 1` or `t⁶ = 1`, and the order sets for `t = q` and `t = q^{±2}`. The other places use the same sets. Order 6 is now excluded from the sentence on BQP-complete approximation, which agrees with Freedman, Larsen and Wang.

**The hardness for alternating links does follow.** For an alternating diagram `V_L(t)` is a sign times a power of `t^{1/2}` times the Tutte polynomial of the checkerboard graph at `(-t, -1/t)`. The unit is found from the writhe in polynomial time. Every connected planar graph is the checkerboard graph of an alternating diagram, which is built in polynomial time. Vertigan's exceptions for planar graphs are the curves `(x-1)(y-1) = 1` and `= 2` and the points `(1,1)`, `(-1,-1)`, `(j,j²)`, `(j²,j)`. On `xy = 1` with `x = -t` they give: first curve, `t² + t + 1 = 0`; second curve, `t² = -1`; the points, `t = -1, 1, -j, -j²`. These are exactly the eight points. I did not have Vertigan's paper itself; I read its Theorem 5.1 as quoted (Theorem 4.1) in the paper "The Complexity of Counting Edge Colorings", through a summary tool that did not show the name behind the reference number. Compare it with the paper if you have it.

Signed on one clause:

1. **The point `t = 0`.** The page says "at every other algebraic `t`". `V_L` is a Laurent polynomial in `t^{1/2}`, so `t = 0` has to be left out. Write "at every other non-zero algebraic `t`".

Two remarks, not clauses. The old author notes of 2026-12-07 and 2026-11-28 on the page still speak of six points; the new note above them corrects this. Two more pages cite only [jaeger1990] for the hardness (`p-vs-np-open-problems` and `pnp-toda-valiant-counting-barriers`); they speak of the Jones polynomial in general and name no point and no alternating links, so I ask for no change there.

This corrects a cited fact, so it needs the owner's card.

**Clause settled, read at 672e753517.** The page says "at every other non-zero algebraic `t`". This is the only change to the texts and the Lean files since e67502bb3a, so the signature holds for this head, with no open clause.

## 2026-12-29 status-lag close (qou-y48h Batch 2)
Verified 100% landed on `origin/main` (`728e4fdb41c8`) via merged PR `#21305` (`merge_commit_sha=8b1fbbed226`, commits `e67502bb3a` & `672e753517`), closing Issue `#21298`: `jvw_tractable_orders_every_item` (`JonesTractableOrdersSets.lean`, `0 sorry`) and all four target pages (`jvw-tractable-orders`, `skein-transseries-grade-and-counting-decision-barrier`, `qou-p-neq-np`, `p-vs-np-framing-intro`) with the second-reader clause settled are live on `origin/main`. Rule §13a verified (`0` open conjecture references).
