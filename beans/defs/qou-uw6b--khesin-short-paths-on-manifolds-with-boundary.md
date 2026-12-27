---
# qou-uw6b
$schema: bean/1.0.0
title: "Khesin short-paths theorem on manifolds with boundary (ShortPathsTheoremCompact)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T18:41:59Z
updated_at: 2026-12-27T18:41:59Z
parent: qou-5vkl
---

This bean splits off from qou-uw6v, whose closed case is proved: `short_paths_closed : OnClosed (ShortPathsTheorem ∧ LimitsAgree)` in `KhesinClosed/ShortPaths/ShortPathsClosed.lean` on PR 20814.

`ShortPathsTheoremCompact` (KhesinCorrected.lean) drops the hypothesis that every point is an interior point, so it also covers compact simply connected manifolds with boundary.

What is needed: half-space versions of the chart, leg and flow lemmas. The current proof uses `h.interior` for each of these:
- `exists_good_legs`
- `fam_leg`
- `isFiniteMeasure_volume`
- `flow_pres`
- `continuous_flow_manifold`

Done when: `ShortPathsTheoremCompact` is proved sorry-free, or a precise gap is recorded.

Ordering: the coordinator relayed on 2026-12-27 that this thread drains the other slice beans first, then returns here.

## 2026-12-27 scoping (thread "Drain stability beans, slice 5 of 5")
I measured where the closed proof uses the hypothesis that every point is interior: 139 files under `KhesinClosed/` state `interior (range I)`. They cluster in ShortPaths, RandomPolygon, LinkSums, EndLoops, RandomLegs, LineIntegral, Gauge, Traces, SplitPaths and UnitLimit.

The slice beans this thread could still act on are drained:
- tkin, vrtx, vsch, w2sm and whld are claimed by "Prove cited information and knot results in Lean".
- vstf's remainder is in cat-harness-tools, which this thread cannot push to.
- v6so and qsb4 wait on owner choices.
- zqp4's stages are claimed elsewhere.
- z7oh has one producer left with no cheap speedup.
- y48h is a standing triage bean.

This thread now starts here, from the ingredients that `short_limit` calls directly.
