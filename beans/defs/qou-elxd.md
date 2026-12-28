# qou-elxd
$schema: bean/1.0.0
title: "Virtual subwords, cut entanglement and the Borromean connected part: one theorem for every claim"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T21:14:00Z
updated_at: 2026-12-28T21:14:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21419

Pages: observations/virtual-subword-remark.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2026-12-28 at b087f638d44d, two clauses open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at b087f638d44d, the page against `virtual_subword_remark_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

The correction is right: `delta` is negative, so only the logarithm of the ratio is defined. The writhe splitting, the two readings of
the shift, the cuts and the Milnor number of the word, the Burau image, the connected part, the bounds and the sign change of the Jones
value agree with Lean. The value of the Jones polynomial agrees with the one on the Borromean trace page (`h^2 = u`).

Two clauses:

1. The page says that the formula for `y` holds "over the ring Z[t^(+-1)] with u + 4 inverted". The theorem has it for real `t > 0` only.
   `/mnt/project-files/second-readings/borromean-ratio-over-rings.lean` proves it over every commutative ring and compiles, with the
   last form multiplied by 4. As written, that form has the coefficients 3/4 and 1/4, so it needs 2 inverted too: say so, or
   write `4y = 3u^2 + u^3/(u+4)`.
2. The page uses the Jones polynomial of the Borromean rings without writing it down and without a source. State it, and cite Jones's
   formula for closed three-strand braids, or link the page that has it.
