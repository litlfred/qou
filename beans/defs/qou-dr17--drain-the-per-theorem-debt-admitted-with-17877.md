---
# qou-dr17
title: Drain the 130 units of per-theorem strangler debt admitted with PR 17877
status: in-progress
type: task
priority: normal
tags:
    - transcendental
    - strangler
created_at: 2026-12-23T04:00:00Z
updated_at: 2026-12-24T06:31:42Z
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
