---
# qou-tnz3
$schema: bean/1.0.0
title: Hecke / TL / Young family to Core (no archimedean step)
status: in-progress
type: task
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-tnz0
---

40 modules, 641 algebraic theorems. √ in unitary normalisation = algebraic extension; restate over CommRing (base-ring recipe), keep names with export.

Rules: qou-lean-rules §7e. Gate: transcendental-per-theorem. Don't edit other threads' open PRs.

## 2026-12-20 — slice MarkovConventionSeparation (PR #16103)
Kernel bounds, convention D and the C/D separation moved to QOU/Core/MarkovConventionKernel.lean, ring-first over an ordered comm ring; Transcendental keeps convention C (√q) only. Module debt 9 -> 2. Session https://claude.ai/code/session_01Qmmkt6YsGenE59W7DeRwEr
- 2026-12-20: KZHolonomy/BraidRep.lean checked: its "algebraic" rows (gen_braid, gen_comm, isUnit_genImage) are about genImage, which is defined from the analytic fundamental solution; moving them needs the braid relations abstracted over any family of units satisfying the KZ flatness consequences (QOU.Core.KZHolonomyBraidRep), not a mechanical move. Left for a dedicated slice.

- 2026-12-22: KZTwoStrandHecke split into a 9-step chain (debt 8 -> 0), branch claude/tnz3-slice-1797954898, strangler clean; PR waits on an owner card (thread 'Prove Bragg spacing for crystals').

## 2026-12-22 (thread "Prove Bragg spacing for crystals")

PR #17477 (issue #17475): KZTwoStrandHecke split into one-step Transcendental modules, debt 8 -> 0. Owner card 2026-12-22 "Open it and merge". Handed to merge steward.



## 2026-12-24 06:35Z claimed
Claimed by 'Work the backlog, lane 2 of 3' (06:30Z refill).


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 07:40Z lane 2: batch 1 PR #18764 (issue #18742), branch claude/tnz3-lane2-*: QCltMarkovSpectralMeasure (debt 5->0, Core/QCltMarkovLevelOne over CommRing) and YoungDiagramPincerRemainderBounds (debt 5->0, Core/YoungDiagramPincerCertificate over N/Z). Note: QCltMarkovJonesSymmetric/Root rows are Matrix statements; moving them to Core trips the matrix-use ratchet, so they need an End restatement first.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 08:45Z lane 2: batch 2 PR #18837 (A2MomentSkeleton debt 2->0, Core/A2MomentSkeletonWitness over ordered comm rings). Remaining Hecke/TL/Young rows checked and left: jones_variance_pos (6 ℝ call sites with δ⁻¹); qFactReal_pos and isSemisimpleRing_H2A_real (definitions over ℝ upstream); ann_sMat_of_ann, JonesSymmetric/JonesRoot rows (Matrix); others are extra archimedean steps (chain splits, not Core moves).


## 2026-12-26, backlog lane 2 (evening)

2026-12-24: PRs #18764 and #18837 merged. Owner card 08:56Z: 'Yes, admit one module' (one new basis-free T3 Core module for the spin-chain matrix moves). Lane 2 starting step 1 of tnz3-plan/matrix-moves-plan.md on 2026-12-26.


## 2026-12-26, backlog lane 2 (evening)

2026-12-26: step 1 of the matrix moves = PR #20055 (issue #20043), QOU/Core/SpinChainSymmetric (admitted T3). JonesSymmetric debt 12->6, Matrix 13->8. Step 2 (call sites -> Core, drop the 6 real wrappers) waits for its merge.


## 2026-12-27, backlog lane 2 (evening)

2026-12-27 01:24Z: matrix steps 1 and 2 merged (PRs #20055, #20212). JonesSymmetric debt 12 -> 3 (exists_nodal_eq_zero, exists_ann, specWeight_nonneg remain). Step 3 (QCltMarkovJonesRoot, 12 rows) next.


## 2026-12-27, backlog lane 2 (evening)

Step 3 merged 2026-12-27 as PR #20339 (ca0a5a2e6d): path model as linear maps; JonesRoot matrix uses 6->1, debt 12->8. Left: variance_pos_of_one_lt ordered-ring versions, ann_sMat_of_ann.

Claimed by Swarm-1 (2026-12-31 15:29Z)
