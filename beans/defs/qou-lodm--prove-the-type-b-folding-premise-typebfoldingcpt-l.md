---
# qou-lodm
$schema: bean/1.0.0
title: Prove the type-B folding premise TypeBFoldingCpt (Lusztig 2003)
status: completed
type: task
priority: normal
created_at: 2026-12-28T11:44:20Z
updated_at: 2026-12-28T14:27:45Z
parent: qou-5vkl
---

QOU.BraidsAndKnots.TypeBFoldingCpt (lusztig2003) is the open Prop premise with the most users, 7, in scripts/lean-external-input-inventory.py on main (2026-12-28). Prove it in Lean over a commutative ring, with unequal parameters as Lusztig has them, and discharge it in all 7 users, or correct the statement.

## 2026-12-28 11:44Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 12:02Z: done on a local branch (owner card pending)
TypeBFoldingCpt now has an instance, TypeBFold.instTypeBFoldingCpt: the type A_{n−1} Hecke algebra with T_i² = h T_i + 1, for any n, any h and any nonzero commutative ring. So the seven users hold without the assumption.
The general part, over any commutative ring and any Coxeter system with unequal parameters, is in three new modules under HeckeTemperleyLieb: GenericHeckeAlgebra, GenericHeckeBasis (the T_w basis, when conjugate simple reflections have equal parameters) and DiagramFold.
Not proved: that the fixed subgroup of S_n is Coxeter of type B with Lusztig's weights. That stays a citation, and the C, P, T reading stays a conjecture. Next: prove the type-B statement.
All checks pass. Close this bean when the PR merges.



## 2026-12-28 12:26Z: second part proved, same branch (one replacement card covers both)
Proved in Lean, under HeckeTemperleyLieb:
- CoxeterCriterion: a group with involutions and a suitable length function is a Coxeter group, and the length is its weight function.
- DiagramFixedSubgroup: Steinberg's theorem for any Coxeter system and any diagram involution, with weights M i (f i).
- TypeBFixedSubgroup: the centraliser of the longest element of S_n is Coxeter of type B_m, m = ⌊n/2⌋, with weights 2, ending in 1 for even n and 3 for odd n.
The paper gains prop:diagram-fold-fixed-subgroup, and conj:type-b-folding-cpt links to it. Its C, P, T reading stays a conjecture. All checks pass.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21286 is open, ready and with the merge manager.



## 2026-12-28 14:28Z: litlfred/qou#21286 merged
Closed.
