---
# qou-1bug
$schema: bean/1.0.0
title: 'pre-transcription ratchet red on main: 6 new post-transcription modules'
status: in-progress
type: task
created_at: 2026-12-22T17:20:27Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-trd0
---

Gate re-measure 2026-12-22 on main 44cb18e907 (thread "Drain the stability backlog chores"): `python3 scripts/pre-transcription-audit.py --check` exits 1 with 6 NEW entries: QOU/MassTheory/FlipSymmetryGenInverse.lean (T4), QOU/MassTheory/NucleonAetherLink.lean (T4), QOU/Nuclear/NPBoundElectronMarkovRatios.lean (T4), QOU/Nuclear/NPChargeSymmetryTheta.lean (T3), QOU/Nuclear/NPPremiseNSuperselection.lean (T3), QOU/Nuclear/NPPremiseNTwoStrand.lean (T3). Done when: each module is moved below its zone or stated over the pre-transcription carrier, and --check is green. Not mechanical: these are Lean statements (owner card first for any math change). The drained side (159 entries) was lowered in the baseline-tightening PR.

## 2026-12-23 17:15Z re-measure (lane 1 thread): NOT done
On main 0581a9b2f13, `python3 scripts/pre-transcription-audit.py --check` exits 1: zone violations 0, new 46, grew 0, drained 15. The 6 modules above are still NEW, with 40 more (e.g. QOU/BringsSurface/BringH1Cup.lean, BringH1ModTwo.lean, BringH1ThetaModel.lean, QOU/Core/KohnoThm128Tq.lean, QOU/MassTheory/ColouredJones*Holonomic.lean). The per-PR strangler diff stays clean because it compares against each PR's base, so main accumulates. Keep open.

## 2026-12-27 14:25Z claimed (thread "Drain stability epic, second sibling", epic qou-trd0 owner)
Re-measured on main 801f7d798f: new 21, grew 0, drained 1. All 21 were merged with `Strangler-admit:` lines carrying owner card taps, but no baseline rows were added. Open PR #20368 adds 15 of them and shrinks the drained rows. The other 6 (QuadraticDescentLie, RankGroupLieCompactSO, RankGroupLieCompactSOOdd, RankGroupLieCompactSp from #20241; DerivationLocalization from #20257; WilsonAxisExchange from #20246) each have an admit line too; this thread adds them in its own PR. Done when both merge and --check is green.

Claimed by Swarm-1 (2026-12-31 15:29Z)
