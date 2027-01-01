---
# qou-dlx3
$schema: bean/1.0.0
title: 'Prove the dilogarithm and Yekutieli premises: Cl₂ pentagon, complex Li₂ summability, BlowupYekutieli'
status: completed
type: task
priority: normal
created_at: 2026-12-28T11:26:10Z
updated_at: 2026-12-28T14:27:44Z
parent: qou-5vkl
---

From scripts/lean-external-input-inventory.py on main (2026-12-28), open Prop premises:
- QOU.Archimedean.DeeperFillers.Cl_2_PentagonIdentity (zagier1986), 2 users.
- QOU.Archimedean.UpstreamAdditions.ComplexLiTwoSummable (zagier1986).
- QOU.AlgebraicSubstrate.BlowupYekutieli (yekutieli2010), 4 users.
Prove each in Lean as generally as possible and discharge it in its users, or correct the statement.

## 2026-12-28 11:26Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 11:44Z: done on a local branch (owner card pending)
(1) Cl_2_PentagonIdentity was false for arbitrary angles. It is restated with the pentagon closure condition, and the restatement has an instance; on the unit circle the relation is the duplication formula of Cl_2.
(2) ComplexLiTwoSummable z is proved equivalent to ‖z‖ ≤ 1.
(3) BlowupYekutieli is derived when the obstruction does not depend on the lifts chosen below it. A counterexample shows that independence fails in general, and def:blowup-yekutieli is corrected to match.
All 16 ratchets, the KG check and the paper preflight pass, with no growth in the transcendental ratchets. Close this bean when the PR merges.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21280 is open, ready and with the merge manager.



## 2026-12-28 14:28Z: litlfred/qou#21280 merged
Closed.
