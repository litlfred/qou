---
# qou-85aj
title: 'lean-axiom-guard: 54/59 registry modules have no source (pre-Q3 paths); missing source must fail freshness'
status: in-progress
type: bug
priority: high
tags:
    - lean
    - qa
    - axiom-guard
created_at: 2026-12-07T18:43:28Z
updated_at: 2026-12-07T18:43:28Z
parent: qou-rtxm
---

Lane axguard (Lean foundations residuals swarm, 2026-12-07).

Finding (run on PR #13013, 2026-12-07): on main, 54 of the 59 modules named in the
`scripts/lean-axiom-guard.py` registry have no source file in the tree. They are
pre-Q3-restructure module paths (QOU.Archimedean.*, QOU.Knot.*, QOU.Encounter.*,
QOU.Machinery.*, QOU.BraidKnot.OVTopAssembly, QOU.SchurWeyl.BranchingGenericity, ...).
`check_freshness` did `if not src.exists(): continue`, so `--can-run` said READY,
and a full run then failed at import because orphan old oleans collide with current
modules ("environment already contains ... from HeckeTemperleyLieb.IwahoriHeckeAlgebra").

## Done when
- every registry row names a module whose source exists on main and a declaration
  that resolves (rows whose declaration no longer exists anywhere are moved to a
  marked retired section the guard skips, listed in the PR);
- a missing registry-cone source is a FAILURE in `check_freshness`, so `--can-run`
  says BLIND/NOT READY; selftest covers it;
- a full guard run against a warm lean-direct overlay exits 0, or every mismatch is
  reported in the PR (promotions recorded, regressions flagged, never silently
  rebaselined).
