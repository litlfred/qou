---
# qou-elwv
$schema: bean/1.0.0
title: "Specht module recognition fails over the integers: S^(2,1) and its dual; one Lean theorem for the page"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T19:50:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg2
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21386

Pages: mass-habiro-plancherel/specht-module-recognition.

## Done when
- [ ] The page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at e391620a377e); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at e391620a377e: `mass-habiro-plancherel/specht-module-recognition` with its proof against
`QOU.BraidKnot.SpechtHook.specht_recognition_every_item`. The theorem compiles here and uses only `propext`, `Classical.choice`,
`Quot.sound`. No open clause.

The recognition theorem, the reading of the hypotheses over a field, the two descriptions of `S^(2,1)` and its dual, the three
hypotheses when 6 is not a zero divisor, the criterion "3 is invertible", and the invariant vectors modulo 3 are all in the theorem,
with nothing assumed that the page does not say. I followed the proof by hand: the central elements, the argument with elements of
`Z[S_n]`, the left inverse, and the two maps between `S^(2,1)` and its dual.

Small, no signature waits on it: the theorem takes `R` and `V` in `Type`.
