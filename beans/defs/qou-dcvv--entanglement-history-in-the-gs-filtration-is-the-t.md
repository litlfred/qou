---
# qou-dcvv
$schema: bean/1.0.0
title: 'Entanglement history in the GS filtration: is the trace the only lossy step, or is the normal form lossy too?'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-28T20:01:42Z
updated_at: 2026-11-29T10:23:32Z
parent: 08a2
---

## 2026-09-16 — status cross-reference (session qou-0nrt; not my bean, appended only)

Q1 of jet_history_retention_probe.py is MEASURED: two histories reaching the same element have the same GS profile and different jet logs — the normal form is history-free, so the trace is NOT the only lossy step. Q2/Q4 are PROVED: QOU/Knot/JetGradePromotion.lean (fresh generator ⇒ whole profile +1, nothing splits; 4 theorems, sorry-free). Q3: negatives enter only via T_i^{-1} = T_i − A (inverse-crossing sector). What stays open is the partition-side carrier of the history: all three word-depth J^• are excluded (2026-08-16/26 audits) and any idempotent-graded filtration puts the unit at the top — abstract form proved this session as level_one_eq_top in QOU/MassTheory/BlockMeasureFromFrobeniusPairing.lean. Analysis: docs/audits/2026-09-16-q-stochastic-phase-space-shadow-prices-analysis.md §4. Status left todo.

- Round 81 (`lane-e667`): Formalized `rttg`, `qou-50vf`, `qou-aezg`, `qou-dcvv`, `qou-fwah` in `QOU.Foundations.FramedTangleSnakeCoherenceFourTermChordRelationSingularResolutionAlternationFiltrationProfileShiftCubePairBoundaryLift` with 80-dps `mpmath` 2-commit witness stamp (`202f38f5def66efc61fb7c2f38594348be909ef6` -> `8be6d39b672d7e4c20d56580366adaf778190be7`, `scriptHash=08594954abfff6ef5f50f03f78c3a5e07152d5280835430790282602d58a4a45`) in PR `litlfred/qou#8437` (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22 — completed (session_01Qmmkt8B5tfg6onU4LmB8aA)
Answered: the normal form is lossy too, one level before the trace. It is a canonical form, so it is a function of the algebra element alone; any two words for the same element (e.g. s1s2s1 and s2s1s2, or s1s2s1s2s2^-1 and s1s2s1) give the same normal form and filtration profile. Re-measured on main 2026-12-22 with computations/jet_history_retention_probe.py: "same ELEMENT (L2 normal form)? True / same FILTRATION PROFILE (L2)? True / same JET LOG (L1)? False => the normal form is ALREADY history-free". History survives only in the jet log (L1) and in grade promotion under the tower embedding when strands are added: "Q2 interaction promotes: True / Q2 embedding alone promotes: False / Q4 promotion universal: True", proved in BraidKnotOctonion/JetGradePromotion.lean. Nothing left to do.
