---
# qou-tbmr
$schema: bean/1.0.0
title: 'Prove the two GGZ obstruction hypotheses in Lean (blocked: Mathlib unimportable)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-06T03:41:38Z
updated_at: 2026-12-27T02:36:01Z
parent: b9cj
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-09-06 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## 2026-12-13 — stale "blocked: Mathlib unimportable"; hypotheses landed (thread "Follow up framed-trace energy results")
Per docs/audits/2026-11-23-backlog-drain-batch6-ledger.md row 12, Item B (the GGZ hypotheses in Lean) landed in PR #6898: `QOU/EightfoldWay/ObstructionClassForcesComplexType.lean` and `ObstructionH2Mathlib.lean` (group-cohomology level, Mathlib `cocycles₂`/`coboundaries₂`). Mathlib is importable now. Not re-verified by compile here (no toolchain run). Remaining open part of #6897 is Item C, `qou-0y6l` (Gröbner/msolve wall), not this bean. Left at todo for the owner to close after a lean-direct check.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: The GGZ hypotheses landed in PR #6898 (merged 2026-09-07): ObstructionClassForcesComplexType.lean is on main with no sorry. Not closed here: the 2026-12-13 note asks for a lean-direct compile check first.
Theme: structural carriers and constructions (card G2).



## 2026-12-27 00:17Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 00:17Z compile check (so(N) thread)
Checked at main 2afd6a8a13 with Lean 4.24.0 run directly. ObstructionClassForcesComplexType, ObstructionH2 and ObstructionH2Mathlib compile (exit 0, no sorry). All 25 theorems use at most propext, Classical.choice and Quot.sound. ObstructionH2 proves both hypotheses for classes in H²(Γ; ℤ/3) (obs_dual_holds, obs_congr_holds), and cls_eq_zero_of_cohomologous_neg is unconditional. Gap, so do not close yet: no theorem connects these cocycles to an actual projective representation, and ObstructionDuality has no instance. In progress: for any central extension by an exponent-3 group with an inverting automorphism, a self-dual projective representation lifts to a homomorphism. The relative class in H²(M, ∂M) stays checked by computation only.



## 2026-12-27 00:51Z
The missing step is proved as QOU.Eightfold.exists_lift_of_selfDual. For any surjection G → Q with central kernel of exponent 3 and an endomorphism of G inverting the kernel, a self-dual representation into Q lifts to G. It waits on the owner's card; no PR yet. Close this bean when it merges.



## 2026-12-27 01:21Z
The lift is in litlfred/qou#20327. Close this bean when it merges.



## 2026-12-27 02:36Z closed
litlfred/qou#20327 is merged. It contains EightfoldWay/SelfDualProjectiveLift.lean (exists_lift_of_selfDual).
