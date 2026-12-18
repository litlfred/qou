---
# qou-atsd-t4
$schema: bean/1.0.0
title: 'T4: hard Mathlib gap — Tannakian reconstruction gives G connected reductive positive-dim (rank exactly 1, not finite SL2 subgroup)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-atomicity
created_at: 2026-07-25T20:32:48Z
updated_at: 2026-12-16T21:23:12Z
parent: qou-8lxd
---

## Implementation Note (PR #8221)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/TorusZeroVolumeConnectedRankOneBringChiralityMassClosureAndJordanTwentySix.lean` and `computations/probes/torus_zero_volume_connected_rank_one_bring_chirality_mass_closure_and_jordan_twenty_six_probe.py` (witness `computations/probes/torus-zero-volume-connected-rank-one-bring-chirality-mass-closure-and-jordan-twenty-six.witness.json`, `3849d3633186444056f013bfbcda743be84b0a9c`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

- **Completed (2026-12-16T21:23:12Z)**: Merged in `litlfred/qou#15267` (`origin/main @ 8c9c1828398`, owner Q2 Option 1 approval).

## 2026-12-18 — S1 follow-on (PR #15614)
`QOU/Confinement/AtomicityTangentForm.lean`: T6 proved from the definitions (a dual-number tangent of a J-preserving group is symplectic ⇒ `SelfDualToSymplectic`). T4 evidence at SL₂ only: the diagonal-torus tangent space is K·diag(1,−1), dim 1 = rank 𝔰𝔩₂; general `RankGroupEqRankLie` open. W stays postulated.
