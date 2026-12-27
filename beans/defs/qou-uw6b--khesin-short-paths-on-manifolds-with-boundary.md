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

## 2026-12-27 measured cone (thread "Drain stability beans, slice 5 of 5")
`ShortPathsClosed` imports 979 modules. 930 of them are KhesinClosed files, and 138 of those state `interior (range I)`. The list covers every layer: charts, cones, legs, gauge, Link and Link.unique, the random polygon and leg arguments, traces, and the finite measure.

The route I propose is not yet checked in Lean:
1. ∂M is ν-null.
2. ∂M is invariant under the flow, because a flow defined for all times forces ξ to be tangent to ∂M.
3. So almost every pair of orbits stays in the interior, and that suffices for the L¹ statement.

The obstacle: the interior is an open manifold without boundary, but it is NOT compact. The closed proof uses compactness for uniform bounds: the gauge length, the kernel cover, the finite measure, and the bounded paths. Two ways forward:
- (a) Redo those bounds for a compact manifold with boundary, using half-space charts.
- (b) Exhaust the interior by compact sets and control what is lost near ∂M.

Either is a long arc, comparable in size to the closed proof.

## 2026-12-27 literature check
Khesin's survey (`library/helicity03mmj`, sec 2) allows a boundary, with ξ tangent to it. For the proof it cites Arnold [1] for the short-path systems and Vogel [25] for the L¹ approach with geodesics. Neither source is in `library/`, so the boundary argument in the sources has not been read. Ingesting Vogel is the cheap first step for either route. A web search through the arXiv network policy may be needed for that.

## 2026-12-27 18:44Z owner: "try both"
The owner said to try both routes. This thread does the compact-pieces route first, then the half-space charts.
