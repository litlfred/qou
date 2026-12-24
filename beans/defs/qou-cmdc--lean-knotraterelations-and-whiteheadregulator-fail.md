---
# qou-cmdc
$schema: bean/1.0.0
title: 'Lean: KnotRateRelations and WhiteheadRegulator fail on unknown identifiers (missing open)'
status: completed
type: bug
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:17Z
updated_at: 2026-12-22T11:22:17Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/12682 (#12682). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## 2026-12-22 — landed (thread "Probe lattice stiffness and anisotropy")
On main 25651c4f38: WhiteheadRegulator.lean line 28 opens `_root_.ClausenFunctionMathlibFiller`, and `lean -DautoImplicit=false` on it gives no error; KnotRateRelations.lean no longer mentions FiveTwoTriangulation (its open is now `Real Filter`, after the chain splits bd75ae647e and e16143bf35). Issue #12682 closed.
