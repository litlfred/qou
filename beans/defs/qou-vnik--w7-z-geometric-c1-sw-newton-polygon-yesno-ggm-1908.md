---
# qou-vnik
$schema: bean/1.0.0
title: 'W7: z-geometric C1<->SW Newton-polygon yes/no (GGM 1908.07065)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-24T15:53:20Z
updated_at: 2026-12-22T09:46:48Z
parent: qou-frzo
---

## Progress Note (2026-11-16, PR #8201)
- Formalized in `folio/quantum-observable-universe/lean/QOU/MassTheory/C1ConnectionThetaAndKSWallCrossing.lean` (wired into `QOU.lean`, `0` `sorry`, `0` `axiom`, `0 CRITICAL / 0 advisory` across all 7 Lean static vacuity/borrowed-name audits).
- Verified by 80-dps `mpmath` / exact rational probe `computations/probes/c1_connection_theta_and_ks_wall_crossing_probe.py` and witness `computations/probes/c1-connection-theta-and-ks-wall-crossing.witness.json` (`scriptCommitSha: 6a7d9973a198adec786d4227a4bfc12f4785934e`, `scriptHash: c4713523ced0`, `allPassed: true`, `0` raw `float64` fields).
- PR: https://github.com/litlfred/qou/pull/8201 (`671820c7c233d2a9562f6f72f68cfb5b01b9b764`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — reconciled (resurgence lane, swarm qou-sfms)

Checked against origin/main 129211883: not completed, not superseded; stays todo.
The progress notes citing PR #8201 refer to batch PRs closed unmerged; their Lean files and witnesses are not on main.
Convention-D re-check (qou-3qla, docs/audits/2026-12-15-resurgence-arc-convention-d-recheck.md, PR #14606): see below.
The module-level Newton-polygon answer is on main: QOU/MassTheory/ThetaSlopeArithmetic.lean (ggm_anisoclinic, pullback_cannot_reach_ggm): C1 slopes {1/2,1/2} and GGM {-1,+1} are inequivalent and no ramified pullback reaches GGM. Whether the z-geometric version asks anything more is put on the R1 card.
Grouped under theme R1 (C1 q-difference operator); cards in /mnt/project-files/milestone-drain-2026-12-15/conjectures-cards/resurgence-lane/.

## 2026-12-22 — completed (owner card R1, option A)
Answered on main: folio/quantum-observable-universe/lean/QOU/MassTheory/ThetaSlopeArithmetic.lean (ggm_anisoclinic, pullback_cannot_reach_ggm). C1 has Newton slopes {1/2,1/2}, GGM eq. 49 has {-1,+1}; they are inequivalent q-difference modules and no ramified pullback x -> x^(1/l) maps one to the other (slopes scale uniformly, RSZ Thm 2.2.1(iv)). Reopen if the z-geometric reading asks more than the module question.
