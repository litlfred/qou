---
# qou-elxa
$schema: bean/1.0.0
title: "Per-block trace extensions and the u-coordinate identities in Lean, with two wrong claims corrected"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:05:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21401

Pages: mass-endomorphism/qbeta-per-block-chi-closed-forms-extensions, mass-endomorphism/u-coordinate-discharges, mass-endomorphism/u-coordinate-discharges-table-data.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at 484fa39c33af); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 2376bba3ef, the pages against `per_block_extensions_every_item` and `u_coordinate_every_item`. Both theorems compile here and
use only `propext`, `Classical.choice`, `Quot.sound`. The statements on the pages agree with them.

Both corrections are right. The old closed form and the coefficient -41/9 belong to the grouped word; the new numerator and -23/9 agree
with the catalogue page `qbeta-delta-tau-surrogate-taylor-coefficients` and with my own expansion. The recursion belongs to
`sqrt(q)/(1+q)`, and `q^3/(q^2+1)` has linear coefficient 1.

One clause:

1. `mass-habiro-plancherel/qbeta-z-recursion-to-ck-recursion-bridge-proof` still has the confusion that Extension 5 corrects. It says
   that the recursion comes from `z(q) = sqrt(q)/(1+q)`, and then, in point 2 of "Bridge to closure", that "the Markov parameter z(q)"
   of the canonical weights is its source. The canonical weights belong to `q^3/(q^2+1)`, so this recursion is not input to them.
   Correct point 2, or say there that the recursion is not the one of the canonical parameter.

This text replaces a copy of the reading of qou-elwx that stood here since the bean was made; that reading was never about these pages.

Settled at 484fa39c33af (head of PR 21403), no open clause. The difference from 2376bba3ef is one page,
`qbeta-z-recursion-to-ck-recursion-bridge-proof`, and its review records. Point 2 now separates the function of the recursion from
`q^3/(q^2+1)`, and the references to Extensions 4 and 5 go to the right page. I checked that the `a_n` are not the coefficients of the
canonical weights: at order 2 they give -1/16, and `y_(3)` has 1/2. No Lean file changed.
