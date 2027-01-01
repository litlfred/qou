---
# qou-n72n
$schema: bean/1.0.0
title: 'Epic: exact solutions — replace every numerical search behind a paper-cited value with an exact solution'
status: completed
type: epic
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-sdx0
---

Owner, 2026-12-11, verbatim: "bean to find exact solutions".

Replace every numerical search (optimiser, random restarts, finite-difference derivative, float LP) behind a paper-cited value with an EXACT solution: a closed form, or an algebraic number given as a specific root of an explicit polynomial over ℚ(q), evaluated in mpmath (≥ 80 dps, no float64).

Context: PR #13420 did this for `computations/molecular_angle_master_table.py` (closed-form stationarity equations, NH₃ cubic 3q⁴(1+c)³ = 8c², mpmath findroot at 100 dps) and moved `master_atlas_jacobian_80dps.py`'s VSEPR angles onto the same routine. Its follow-up list is the children of this epic.

Children: qou-0wma (molecular angles: global minimum + minimal polynomials), qou-7k0l (the other 4 cited angle producers using scipy.optimize.minimize), qou-ysqm (3 linprog producers), qou-zxm2 (triage of the 32 remaining cited numpy producers), qou-zl0p (atlas finite-difference Jacobians).

## Done when

Every child is completed; no paper-cited witness is produced by a numerical search.

## 2026-12-25 — epic goal re-checked, stays open (thread "Drain work items on epics")
All children are completed. The second clause of 'Done when' (no paper-cited witness is produced by a numerical search) has not been verified on main. The next step is a census of witnesses whose producer uses a root finder, findroot or optimize, cited by a paper block.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-sdx0` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-sdx0`). All 14/14 child tasks completed; remaining standing exact-solution strangler enforcement continues under parent `qou-sdx0`.
