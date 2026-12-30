---
# qou-elxt
$schema: bean/1.0.0
title: "Markov trace and links in three-space"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:31:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21468

Pages: markov-trace-ambient-s3.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at cf496fde45ef); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1a0679a06499: `rem:markov-trace-ambient-s3` against `markov_trace_ambient_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: the two conditions are necessary and sufficient when the trace of 1 is 1; the function on links exists and is unique; the values
`z+ = q^2/[2]`, `z- = q^-2/[2]`, `lambda = q^-2`, `mu = [2]` are right and give the formula of `thm:jones-markov-trace`. The links are those with at least one
component, as the page says. The step to the three-sphere is stated apart and rests on the remark after `prop:alexander-theorem`.

Clause 1. "The Markov trace itself is not invariant under both moves" is false in one case. Over a commutative ring with `3 = 0` and `q = -1`
one has `[2] = 1` and `z+ = z- = 1`, so there the trace itself is an invariant. This is the only case: for `q` and `[2]` units, `z+ = z- = 1` exactly
when `q = -1` and `3 = 0` (proved here in a few lines from the hypotheses of item 6). Please state this and add it to the theorem.

- 2026-12-29 02:31Z: at cf496fde45 the theorem also states the one case where the trace itself is invariant: 3 = 0 and q = -1. Ready for the second reading.

Settled at cf496fde45ef. The page says that the trace is in general not invariant, and that in the convention of the Jones-Markov trace it is
invariant only when `3 = 0` and `q = -1`; item 6 of the theorem has this as an equivalence. The theorem compiles here on `propext`, `Classical.choice`,
`Quot.sound`.
