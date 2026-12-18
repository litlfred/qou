---
# qou-4b84
$schema: bean/1.0.0
title: 'SM gap: gamma-Z mixing has no object'
status: completed
type: task
priority: normal
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:44Z
updated_at: 2026-12-16T11:50:42Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
sin^2 theta_W is a number, not a mixing rotation of vertex objects.

## Lean class / file
Core/ElectroweakBosonThresholdsAndWeinberg (number only)

## What would discharge it
Construct the weak-mixing rotation on the photon and Z words. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14062 §3c. Epic qou-4iop, milestone qou-htfv.

2026-12-13 (gauge self-coupling thread, #14090): waits on the Z vertex word (qou-faa1). Found: WWZ vanishes for a single-pair Z; the chirality sandwich gives a nonzero one. For 4b84: V is not parallel to the s0 Cartan, which looks like gamma-Z mixing; not computed further.

### Update (2026-12-16T11:50:42Z)
Claimed by W4 claude/sm-weinberg-gim-gap-drain-2026-12-16 (session_92bff8c9-777d-458a-a380-8dd5bf5cc0f3).

- 2026-12-16T13:03:11Z (`origin/main @ a9de20830d58`): Closed via PR #15168 (`WeinbergRotationAndTreeLevelGIM.lean` + 85-dps witness): proved `[CommRing R]` `gamma-Z` Weinberg rotation `RLinearEquiv` and Higgs vacuum kernel.
