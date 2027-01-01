---
# qou-eezr
$schema: bean/1.0.0
title: Prove Lemma 9.2 of Fortier Bourque 2023 in Lean (NoOneDimensionalRep, Bring triangle surface)
status: todo
type: task
priority: normal
created_at: 2026-12-28T08:17:30Z
updated_at: 2026-12-28T14:27:45Z
parent: qou-5vkl
---

qou-ctit stated QOU.BringsSurface.TriangleSurface.NoOneDimensionalRep (arXiv 2302.02540v3, Lemma 9.2) as a cited result. The proof stayed cited because it needs Courant's nodal domain theorem and analytic nodal sets, and neither is in Mathlib. The inventory script on main (2026-12-28) still lists it as open. Prove it in Lean, building the nodal-domain input as generally as possible, or reduce it to a named smaller premise.

## 2026-12-28 08:20Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 10:22Z: reduced to one named premise (session_01Qmmkt96R8sZagXRxRgRnJo)
In Lean, noOneDimensionalRep_of_courant derives it from CourantTwoDomains, which is Courant's nodal domain theorem for the first positive eigenvalue on closed hyperbolic surfaces. The proof also gives a stronger bound: if a one-dimensional representation occurs, then area ≤ 4πr(1 − 1/p − 1/q − 1/r). Axioms: propext, Classical.choice, Quot.sound.
The work is on a local branch, not pushed. The owner card asks whether to open the PR and whether to admit one matrix-use crossing (MathlibExt/HyperbolicReflection/Wall.lean).
The bean stays open for a Lean proof of Courant's theorem, which needs Sobolev spaces and the variational description of eigenvalues on the surface. Claim released.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21271 is open, ready and with the merge manager.



## 2026-12-28 14:28Z
litlfred/qou#21271 merged. The bean stays open for the rest of the work.
