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
updated_at: 2026-12-22T10:08:38Z
parent: qou-sfms
---

Issue #14584. lean-direct reports an error at `end_to_end` in `QOU/Core/LightningPath.lean` on main 90fa964061. The source compiles: the restored Lake cache has oleans for `QOU.MassTheory.MassDerivation`, `QOU.Observations.Calculations` and `QOU.Observations.CODATAChain` built before the 2026-12-11 symbolic restatement. Rebuilding those three in order (each rc 0) makes LightningPath compile with no errors (measured 2026-12-15, thread "Drain the stability backlog chores").

## Done when

The qou Lake cache branch is refreshed so that a fresh `scripts/lean-cache-restore.sh` followed by lean-direct on LightningPath.lean gives no error. No source change is needed. Owner of the fix: the merge steward's Lean cache lane (skill `lean-cache-manager`).

## 2026-12-22 — claimed (thread "Drain the stability backlog chores", lane D of milestone drain qou-sfms)

Re-measuring on current main.
