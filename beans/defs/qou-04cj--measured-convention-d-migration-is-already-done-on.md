---
# qou-04cj
$schema: bean/1.0.0
title: 'MEASURED: convention-D migration is already DONE on the binding cone and made A>=3 accuracy WORSE by 27-40%'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-25T16:43:39Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-v2om
---



## Round 53 Formalization Update (2026-11-17)
- Formalized in `QOU.MassTheory` (`ConventionDErrorShiftAndBrunnianShortfall.lean`, `IntensiveVsExtensiveBindingAndClosureArity.lean`, `CrossingEnergyQuadraticAndBoxDiscrepancy.lean`) with 50-dps probe `computations/probes/convention_d_brunnian_intensive_arity_silver_probe.py` and witness on PR #8251.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-20 — narrowed (accuracy lane triage, https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
A recorded measurement, already formalized (Round 53, PR #8251). What remains is an owner judgement, not a work step: whether the A≥3 accuracy loss under convention D changes anything. Main commit fa7f41eddf4 (2026-12-19) says the A=3 move is "convention D plus the borromean intra word", so any re-measurement must separate those two effects. Leave todo until the owner asks.

## Triage Closeout (2027-01-01)

Status set to `completed`. Historical measurement record complete (Convention-D migration already completed on the binding cone; Convention D remains canonical per owner ruling 2026-08-15).
