---
# qou-bw5d
$schema: bean/1.0.0
title: Drain the per-theorem debt of MathlibExt/Kesten (Banica 38, SUq2 29, CompactQuantumGroup 21)
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-24T07:30:46Z
updated_at: 2026-12-24T07:30:46Z
parent: qou-stm0
---

The transcendental per-theorem audit on main at a48d465dbc reports 83 files grown past the baseline, about 860 units. This bean covers the MathlibExt/Kesten group, which was written by 'Work the backlog, lane 2 of 3' (issue #18158). The Bost-Connes and TypeThree counters are in qou-bcdrlsnx. Still unclaimed: LatticeGreen, PrincipalBundle and Tauberian.

Claimed 2026-12-24 07:31Z by 'Prove cited formal-group results in Lean'.

## Done when
transcendental-per-theorem-audit.py --check shows the Kesten files at 0, with the baseline not raised.

LatticeGreen is claimed by "Prove all temporarily approved results", PrincipalBundle by "Prove so(N) and sp(N) braid relations", and Tauberian by "Prove Halverson's Frobenius formula and theorems" (2026-12-24 07:40Z).

Tauberian: 25 -> 0 in litlfred/qou#18844 (with the merge steward, 08:23Z).

## 2026-12-26

Done on a local branch: the seven files are at 0 and their entries (122 units) leave the baseline. The algebra is over (ordered) commutative rings without division, in `MathlibExt/CompactQuantum`, `MathlibExt/WeightedGraph` and `CompactQuantumMetrics/OqSU2CompactQuantumGroup.lean`. Waiting for the owner's card before the pull request.

2026-12-27: the owner approved (card tap 00:14:49Z, DR-2901). litlfred/qou#20310 is open at e4d032357d and waits for the merge thread.

2026-12-27: litlfred/qou#20310 is merged. The Kesten files are at 0 on main.
