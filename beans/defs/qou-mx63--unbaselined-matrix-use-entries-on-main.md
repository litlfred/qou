---
# qou-mx63
$schema: bean/1.0.0
title: 'matrix-use ratchet: 9 unbaselined entries on main (PRs 15489, 15821)'
status: completed
type: task
priority: high
created_at: 2026-12-20T20:30:00Z
updated_at: 2026-12-20T23:00:00Z
---

`python3 scripts/matrix-use-ratchet.py --check` on main reports 9 NEW entries
(33772 vs baseline 33534) in five files that merged without a baseline row:

| File | type | literal | Case (skills/local/matrix-to-end.md) |
|---|---|---|---|
| QOU/MassTheory/FlipSymmetryGenInverse.lean (PR 15821) | 15 | 0 | 1 (generic ring) for the inverse lemmas; residual 5 is case 3 |
| QOU/MassTheory/NucleonAetherLink.lean (PR 15489) | 26 | 2 | 3/4: concrete 3x3 representations eP0/eP1, rhoP/rhoN |
| QOU/Nuclear/NPBoundElectronMarkovRatios.lean | 103 | 57 | 3: explicit Fin 4/Fin 6 entry literals |
| QOU/Nuclear/NPChargeSymmetryTheta.lean | 30 | 8 | 3: S0, S1, K3, G, P on Fin 8 |
| QOU/Nuclear/NPPremiseNTwoStrand.lean | 4 | 3 | 3: Rj, FF, Sw literals |

## Done when
- [x] FlipSymmetryGenInverse inverse lemmas restated over a generic ring (no statement change): 15 -> 5. PR 16555 (merged).
- [x] Owner decides on the case-3 residual: "Restate as Module.End" (card tap 21:06Z). PR 16691: four files 233 -> 2.
- [x] Residual 7 tokens (2 bridges in PR 16691, 5 in FlipSymmetryGenInverse from upstream `gen`): owner card on baseline rows vs restating FlipSymmetryAtOneBridge.
- [x] `matrix-use-ratchet.py --check` clean on main (PR 16691 merged, baseline rows per owner tap 23:13Z).
