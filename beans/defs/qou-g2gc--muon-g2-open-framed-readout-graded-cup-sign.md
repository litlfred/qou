---
# qou-g2gc
$schema: bean/1.0.0
title: "Muon g−2: does an open or framed readout force a graded cup sign? (V7)"
status: completed
type: task
priority: normal
tags: [muon-g2, no-go]
created_at: 2026-12-25T14:20:00Z
updated_at: 2026-12-25T14:40:00Z
---

## What

Test whether the framework forces a graded (−1) sign on a cup in an open (non-class-function) or
framed readout. Positive and size-correct one-loop anomaly on the cup line needs such a sign
(owner convention δ = q + q⁻¹; every positive trace gives a negative one-cup term).

## Done when

Preregistered tests G1–G3 run, Lean checked, verdict recorded.

## Outcome

No-go. A nonzero cup is never odd under a ℤ/2-grading (`cup_not_odd`); every functional
non-negative on cups (every positive state: vector states, traces) gives first(V) ≤ 0
(`firstV_state_nonpos`); framing factors are positive. Lean
`QOU/StandardModel/GradedCupSignNoGo.lean`, probe
`computations/probes/muon_g2_2026_12_18/V7-graded-cup/`, branch
`claude/muon-g2-graded-cup-nogo` (stacked on `claude/muon-g2-classfn-delta`; math PR waits on the
owner's card). Remaining routes: photon off B₃; braid-breaking deformation with a stated principle.
