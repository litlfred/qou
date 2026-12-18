---
# qou-85aj
$schema: bean/1.0.0
title: 'lean-axiom-guard: 54/59 registry modules have no source (pre-Q3 paths); missing source must fail freshness'
status: completed
type: bug
priority: high
tags:
    - lean
    - qa
    - axiom-guard
created_at: 2026-12-07T18:43:28Z
updated_at: 2026-12-16T11:10:00Z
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

## 2026-12-07 — PR #13085 (issue #13083), head 8d9bdcceaad9454e0119578b479ded34ee1d25e4
- 300 rows repointed to current modules; 20 rows also renamed (namespace changes / decls moved to QOU.Core.HorizontalTranslationGroup and FigureEightVolumeBridgeReal). No rows retired.
- check_freshness: missing source = failure; --can-run says BLIND (NOT READY). Cone walk covers all lakefile lean_lib roots. Selftest extended.
- Full run vs lean-direct overlay /tmp/ovl-axguard: all 309 registry declarations match (rc 0). Awaiting review/merge; not completed until merged.

## 2026-12-16 — Completed (PR #13085 merged on `origin/main` @ `75ddb1e509bc44a51a3c7ae9ae32cd7d4b04cafd`)
- Verified PR `#13085` merged onto `origin/main` (`75ddb1e509bc44a51a3c7ae9ae32cd7d4b04cafd`) and `python3 scripts/lean-axiom-guard.py --selftest` passes all 10 checks (`axiom-guard selftest: PASS`). Reconciled status `in-progress -> completed` per `bean-coordination.md` / `qou-bstl`.
