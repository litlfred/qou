---
# qou-xpmj
$schema: bean/1.0.0
title: Discharge the MISWAbelianisation and HabiroLadderRecursion premises
status: completed
type: task
priority: normal
created_at: 2026-12-28T10:51:20Z
updated_at: 2026-12-28T14:27:43Z
parent: qou-5vkl
---

From scripts/lean-external-input-inventory.py on main (2026-12-28), these are open Prop premises, each with 1 user:
- QOU.BringsSurface.MISWAbelianisation (yekutieli2015, QOU/BringsSurface/BringsSurfaceRoot.lean). PR 21181 proved the mi-sw-abelianisation sketch; check whether that discharges it.
- QOU.QBeta.CKRecursion.HabiroLadderRecursion (habiro2004, mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference.lean).
Prove each in Lean over a commutative ring and discharge it in its user, or correct the statement.

## 2026-12-28 10:51Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 11:10Z: done on a local branch (owner card pending)
(1) MISWAbelianisation: PR 21181 did not give an instance. It now has instances for ordered products in any monoid (miswAbelianisation_orderedProd) and for multiplicative integrals of Cartan-valued connections along paths (misw_abelianisation_path). Not claimed for an integral over a closed surface.
(2) HabiroLadderRecursion: corrected. A q-difference equation does not give the c_k a constant-coefficient recursion (exists_ladder_without_recursion, with c₂ = −1). For a finite sum of q-exponentials, (q;q)_k c_k satisfy one over any commutative ring, with coefficients (−1)^(j−1) e_j (habiroLadderRecursion_heat). That the ladder is such a sum stays open, so it remains a conjecture, with restated text.
Standard axioms; 16 ratchets clean. Close this bean when the PR merges.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21293 is open, ready and with the merge manager.



## 2026-12-28 14:28Z: litlfred/qou#21293 merged
Closed.
