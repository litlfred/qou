---
# qou-elxb
$schema: bean/1.0.0
title: "Ranks of the torus-knot evaluation matrix at every genus, and where the self-consistent criterion closes"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21402

Pages: brings-surface/torus-evaluation-block-rank.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at b087f638d44d); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at c3c80005317c, the page against `torus_evaluation_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

The corrected statement is right: with every strand number that occurs, the criterion is met at genus 2 and at no other genus. I
checked the counting by hand (for `R >= 4`, `s <= R + 3`, so at most three knots against at least four irreducibles) and both
determinants. The ranks at every genus, the support bound, the first three knots `T(3,s)` and the dimensions 5 and 10 agree with Lean.
No other page repeats the old statement.

One clause:

1. The page does not say that the torus knots are `T(r,s)` with `2 <= r < s` coprime. Lean has it in `S`, and the results depend on it:
   the trefoil is also the closure `T(3,2)` on three strands, and `r = 1` satisfies `r(r-1) <= 2g`. Add the condition at the start.
   `prop:cohomological-embedding` uses the same one.

Settled at b087f638d44d, no open clause. I read the difference from c3c80005317c: the page now says `T(r,s)` with coprime
`2 <= r < s`, `r` being the number of strands. No Lean file of this bean changed.
