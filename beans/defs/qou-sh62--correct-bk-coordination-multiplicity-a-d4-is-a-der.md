---
# qou-sh62
$schema: bean/1.0.0
title: 'Correct bk-coordination-multiplicity: a_D^(4) IS a derived Schur-Weyl period; the identification with M_need/z is what is unsupported'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-30T19:43:20Z
updated_at: 2026-11-20T16:06:50Z
parent: qou-59vq
---


- Round 75 (`lane-e667`): Formalized `qou-sh62`, `qou-ss88`, `qou-t1kv`, `qou-csgy`, `qou-fq1i` in `QOU.Foundations.CoordinationPeriodSeparationDisjointBlockFactorizationScalarCascadeQuadraticConventionBridgeInvolutionTrace` with 80-dps `mpmath` 2-commit witness stamp (`c9c8117f7aa28b67e2bf3a4e9b287ae17a2e5af6` -> `6d8ea219d4427f09f7950c85f1a067b42a3dd728`, `scriptHash=3a53f4d978a21ce6466ea7c8d24a6d3d41b356bea8717db46a8c42f512a4c41e`) in PR `litlfred/qou#8402` (`status: in-progress`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8402, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-22 verified on main, closed (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
The correction is already on main (bk-coordination-multiplicity.md, landed in 808c3fc01a2): the block calls a_D^(4) derived (a q-dimension sum, q=1 limit I(4)/4 = 5/2), tests the law M(A) = z(A) a_D^(A) a priori and reports it fails (A=3 overshoot about 30%, 4He +0.55%), calls the magic-shell restriction a selection, and says "the identification of the two is not" derived. Nothing left to do.
