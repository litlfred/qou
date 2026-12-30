---
# qou-elvy
$schema: bean/1.0.0
title: "One Lean theorem stating every item: nine pages (Wess-Zumino, Hopf bar split, colour swap, Laplace obstruction, loop sign, bar folding, SU(N) framing, U(2), Hecke simple modules)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T09:42:05Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21256.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at fd1f1b487b, on 1 clause); owner card; merged.

Note: eight of the nine pages are done. `su2-emergence-dagger-unitarity` (U(2)) is not part of this batch; it stays open.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at fd1f1b487b: the eight page texts (the U(2) page is not part of the batch), the eight theorems named by `lean.ref`, and the main definitions they use. The changed files and everything they import were compiled here (oleans reused only for byte-identical files). Each theorem depends only on propext, Classical.choice and Quot.sound.

Seven pages are signed as they stand.

Signed on one clause:

1. **Simple modules of the Hecke algebra, the text after item 4.** The page says that over a field `e` is the order of `q` when `q ≠ 1` is a root of unity, and the characteristic when `q = 1`; and that for `n = 4`, `e = 2` the restricted partitions are `(2,1,1)` and `(1⁴)`. The theorem does not have these. `hecke-restricted-order-and-four.lean` proves them (`least_order`, `least_char`, `restricted_four`). Add them. That there are five partitions of 4, all restricted for generic `q`, is not in my file; the second half is the last item of the theorem.

The file is in the project folder `second-readings/`, with the same three axioms.

**Clause settled, read at 3b80f336e7.** `simple_modules_every_item` has the order of `q`, the characteristic for `q = 1`, the five partitions of 4 and the restricted ones for `e = 2`. Compiled here; axioms propext, Classical.choice, Quot.sound.
