---
# qou-dgs3
$schema: bean/1.0.0
title: 'Prove DeTurck-Gluck Theorem 7 on S^3 and H^3 (Biot-Savart L2 bound), the named Prop DeTurckGluckS3H3'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T20:25:00Z
updated_at: 2026-12-22T22:15:00Z
---

Self-serve pool line "cited-proof DeTurckGluckS3H3". |phi'| decreases with distance; its integral over the ball of the same volume is N(R); Schur's test.

## Done when

DeTurckGluckS3H3 is a theorem for every ConstCurvature3Space, with the three standard axioms, on main.

Claimed 2026-12-22 by thread "Prove cited descent and Bring results in Lean", session https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc

2026-12-22: proved, `QOU.FluidDynamics.DeTurckGluck.deTurckGluckS3H3` (standard axioms only), local branch, patch /mnt/project-files/milestone-drain-2026-12-22/round5/deturck-gluck-s3h3/. The structure ConstCurvature3Space gained the field dist_le_pi (distances on S^3 are at most pi); without it the statement is false, by two pieces of S^3 at a constant distance close to 2 pi. Shares BathtubBound.lean and SchurTest.lean, unchanged, with the R^3 patch (qou-dtg7). Not done: an instance of the structure at the actual S^3 or H^3 (Mathlib has no parallel transport). Waits for the owner's card.

2026-12-22, later: PR #17593 (issue #17590) open and with the merge steward; owner card "Open it, merge when checks pass". The proof is now the directory DeTurckGluckS3H3/, one analytic step per module.

2026-12-22: closed. PR #17593 merged 21:45Z (e6af98b529bd). `QOU.FluidDynamics.DeTurckGluck.deTurckGluckS3H3` proves the named Prop with axioms propext, Classical.choice, Quot.sound. The instance of the structure at the actual S^3 and H^3 is not part of this item.
