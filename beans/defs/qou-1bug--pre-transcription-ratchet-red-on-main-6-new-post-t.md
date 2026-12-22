---
# qou-1bug
$schema: bean/1.0.0
title: 'pre-transcription ratchet red on main: 6 new post-transcription modules'
status: todo
type: task
created_at: 2026-12-22T17:20:27Z
updated_at: 2026-12-22T17:20:27Z
parent: qou-trd0
---

Gate re-measure 2026-12-22 on main 44cb18e907 (thread "Drain the stability backlog chores"): `python3 scripts/pre-transcription-audit.py --check` exits 1 with 6 NEW entries: QOU/MassTheory/FlipSymmetryGenInverse.lean (T4), QOU/MassTheory/NucleonAetherLink.lean (T4), QOU/Nuclear/NPBoundElectronMarkovRatios.lean (T4), QOU/Nuclear/NPChargeSymmetryTheta.lean (T3), QOU/Nuclear/NPPremiseNSuperselection.lean (T3), QOU/Nuclear/NPPremiseNTwoStrand.lean (T3). Done when: each module is moved below its zone or stated over the pre-transcription carrier, and --check is green. Not mechanical: these are Lean statements (owner card first for any math change). The drained side (159 entries) was lowered in the baseline-tightening PR.
