---
# qou-lpc1
$schema: bean/1.0.0
title: 'Lean cache: stale MassDerivation/Calculations/CODATAChain oleans make LightningPath look red'
status: in-progress
type: bug
priority: normal
tags:
    - lean-cache
created_at: 2026-12-15T08:10:00Z
updated_at: 2026-12-27T14:20:00Z
parent: qou-sfms
---

Issue #14584. lean-direct reports an error at `end_to_end` in `QOU/Core/LightningPath.lean` on main 90fa964061. The source compiles: the restored Lake cache has oleans for `QOU.MassTheory.MassDerivation`, `QOU.Observations.Calculations` and `QOU.Observations.CODATAChain` built before the 2026-12-11 symbolic restatement. Rebuilding those three in order (each rc 0) makes LightningPath compile with no errors (measured 2026-12-15, thread "Drain the stability backlog chores").

## Done when

The qou Lake cache branch is refreshed so that a fresh `scripts/lean-cache-restore.sh` followed by lean-direct on LightningPath.lean gives no error. No source change is needed. Owner of the fix: the merge steward's Lean cache lane (skill `lean-cache-manager`).

## 2026-12-22 — claimed (thread "Drain the stability backlog chores", lane D of milestone drain qou-sfms)

Re-measuring on current main.

## 2026-12-22 — re-measured: still red, still the cache (lane D, qou-sfms)

On qou main `11ee557d6c` with the restored cache, `LEAN_NUM_THREADS=1 lean -DautoImplicit=false QOU/Core/LightningPath.lean` still fails at line 151 with *"Application type mismatch: The argument end_to_end has type ∀ q > 1, MassDerivation.experimental_mu_e_ratio = … → |q - MassDerivation.substrate_q| < 1e-3 but is expected to have type ∀ (q : ℝ) (R : ℝ), q > 1 → R ≠ 0 → …"*. The source's `QOU/Observations/CODATAChain.lean:148` has the expected `(q R : ℝ) (hq : q > 1) (hR : R ≠ 0)` form. The cached `.lake/build/lib/lean/QOU/MassTheory/MassDerivation.olean` is dated Dec 15. No source change is needed. Handed to the merge steward's Lean cache lane; claim released.

## 2026-12-27T14:20:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.
