---
# qou-3a0w
$schema: bean/1.0.0
title: 'Bond rule beyond three particles: land #10301 and re-run N = 3..8 at the Stokes-form q₀'
status: completed
type: task
created_at: 2026-11-29T16:44:46Z
updated_at: 2027-01-01T21:23:08Z
parent: qou-qdpz
---

Draft PR #10301 (issue #10300): Lean BondRuleGeneralN, ChainILPOptimum, ladder character (sorry-free) and a transfer-matrix probe. The optima 30, 36, 50, 60, 70, 80 were computed at the old 50-digit q₀; after the CAL-2 Stokes-form ruling they must be re-run (the Lean theorems take them as hypotheses, so the proofs stand). Also open: k-independence attempt near q = 1, waiting on an owner card in thread "Prove the bond rule for any number of particles".

Source: /mnt/project-files/bond-rule-general-n-2026-11-29/ (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d. Nothing new lands on the open part since the last entry; status stays todo, no claim taken.

For qou-3a0w: #10301 is merged (BondRuleGeneralN, ChainILPOptimum, ThreeStrandLadderCharacter on main); the re-run at the Stokes-form q0 is still not recorded.

## 2027-01-01 21:35Z — re-run recorded; closed (thread "Derive the unbonded-contact binding weight")
The Stokes-form CAL-2 ruling this bean waited on was REVERTED the same day (owner-rulings.md, 2026-11-29: the leading-order form stays the carrier of record). The proton pin `Q_50_DIGIT_STR = 1.10997858275138080759…` has not changed since. So "re-run at the Stokes-form q0" becomes "re-run at the live pin", and it reproduces the record exactly.
Re-run with `computations/probes/chain_transfer_characters_probe.py` on main (exact fmpq, no float):

| N | ILP optimum | floor 10N−4 | feasible bond patterns | k-dependent patterns |
|---|---|---|---|---|
| 3 | 30 | 26 | 5 of 9 | 0 |
| 4 | 36 | 36 | 20 of 27 | 0 |
| 5 | 50 | 46 | 63 of 81 | 0 |
| 6 | 60 | 56 | 196 of 243 | 0 |
| 7 | 70 | 66 | 623 of 729 (k = 3 only) | — |
| 8 | 80 | 76 | 1960 of 2187 (k = 3 only) | — |

- **N = 3 to 6:** full window set k ∈ {3, 6}.
- **N = 7 and 8:** run with k = 3 only. The full N = 7 run passed 30 min and a container restart stopped it.
- **Why k = 3 only still gives the optimum at N = 7, 8:** cost is 2Σk + 4Σm.
  - Raising any window from 3 to 6 adds at least 6.
  - The cheapest bond pattern with Σm = N − 1 (all ones) can save at most 4 against the k = 3 optimum, which carries exactly one m = 2.
  - So no k = 6 configuration beats the k = 3 optimum.
- In every row the optimum sits at all k = 3 with one bond m = 2 (or all ones at N = 4), and the (N−2)-window closure equals the feasible set.
- The Lean theorems take these optima as hypotheses, so nothing in BondRuleGeneralN / ChainILPOptimum changes.
