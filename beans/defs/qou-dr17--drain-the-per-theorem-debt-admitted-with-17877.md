---
# qou-dr17
$schema: bean/1.0.0
title: Drain the 130 units of per-theorem strangler debt admitted with PR 17877
status: completed
type: task
priority: normal
tags:
    - transcendental
    - strangler
created_at: 2026-12-23T04:00:00Z
updated_at: 2026-12-31T16:25:00Z
parent: qou-tnz0
---

Issue: https://github.com/litlfred/qou/issues/17974. Admits are temporary (owner, 2026-12-19: "Not permanent admit on strangulations. Need to fix once others land.").

Scope, measured on main ac7da6de73 with `scripts/transcendental-per-theorem-audit.py --check` (all under `QOU/Transcendental/`):

- `Representations/SU2Group.lean` 7, `Representations/SU2Irreducibles.lean` 10 (DR-1851)
- `Knot/MilnorSmooth/`, 6 files, 43 (DR-1851)
- `FluidDynamics/Sphere3/`, 3 files, 41 (DR-1852)
- `FluidDynamics/HyperbolicSpace3/`, 3 files, 29 (DR-1852)

The 1 unit in `BraidRepBlockCorner.lean` (PR 17703, DR-1912) is in qou-jmb1.

Way: general algebraic lemmas go to `QOU/Core`; an analytic theorem gets its own file with one analytic step.

## Done when

`transcendental-per-theorem-audit.py --check` lists none of these files as grown, with the baseline not raised.



## 2026-12-24 06:35Z claimed
Claimed by 'Work the backlog, lane 3 of 3' (06:30Z refill).

Lane 3 (Claude, session_01Qmmkt8HDzHDC9BvCbvJ2tW), 2026-12-24. Measured on main a48d465dbc: Knot/MilnorSmooth and FluidDynamics/HyperbolicSpace3 are at 0. FluidDynamics/Sphere3 has 1 unit left, and the SU(2) files have 4. https://github.com/litlfred/qou/pull/18828 drains IsEmbeddingV (an audit vocabulary fix) and SU2Irreducibles/EqBotOrTop (an algebraic proof). The remaining 3 units, SU2Group.lean, SU2Group/SpinRepIrreducible.lean and SU2Group/Sym2Adjoint.lean, are algebraic statements about the matrix group SU(2, ℂ). Moving them out crosses the matrix-use, base-ring and pre-transcription ratchets, so they are tracked in a follow-up work item: restate SU(2) over Module.End.



## 2026-12-24 08:11Z lane 3
Most units were already at 0 on main at a48d465dbc (Knot/MilnorSmooth, FluidDynamics/HyperbolicSpace3). litlfred/qou#18828 is with the merge steward and drains 2 of the 5 that remained. Sphere3/Metric/IsEmbeddingV: the audit counts IsEmbedding and Homeomorph as topology, and no module grows. SU2Irreducibles/EqBotOrTop: proved algebraically with a cyclotomic root of unity, |ω|² = 1, and no exp or π. The last 3 (SU2Group, SpinRepIrreducible, Sym2Adjoint) need SU(2) restated over Module.End, which is in qou-wh4o.

## 2026-12-31 — Verified Closed

All 130 per-theorem strangler debt units across all four families (`Knot/MilnorSmooth`, `FluidDynamics/HyperbolicSpace3`, `FluidDynamics/Sphere3`, `Representations/SU2Irreducibles`, and `Representations/SU2Group` including `SpinRepIrreducible` and `Sym2Adjoint`) are drained to `0` nonzero entries in `docs/audits/transcendental-per-theorem-baseline.json` on `origin/main` (`3e204429f3da`), via merged PR `#18828` (`b272938cc8f3`, 2026-12-24) and completed follow-up bean `qou-wh4o`.
