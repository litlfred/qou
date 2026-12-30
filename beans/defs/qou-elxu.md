---
# qou-elxu
$schema: bean/1.0.0
title: "Torus knots of a given genus"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:36:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21469

Pages: torus-genus-index-reading.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 1a0679a06499); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1a0679a06499: `rem:torus-genus-index-reading` against `torus_genus_index_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: items 1 to 5 are the items of the theorem, for the closures in three-space and their Seifert genus. The new sentence in item 4 is right:
a torus knot of genus `g >= 1` other than `T(2, 2g+1)` is a factorisation `2g = ab` with both factors at least 2, and the factors differ because
`a+1` and `b+1` are coprime. Tried by hand: `g = 1` has none; `g = 3` has `2 * 3`, which gives `T(3,4)`; `g = 4` has `2 * 4`, which gives `T(3,5)`. Item 3 is for a
knot, so `r` is odd, as in the theorem. The scope paragraph is unchanged and still says that the rule is a reading.
