---
# qou-uw6b
$schema: bean/1.0.0
title: "Khesin short-paths theorem on manifolds with boundary (ShortPathsTheoremCompact)"
status: todo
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
