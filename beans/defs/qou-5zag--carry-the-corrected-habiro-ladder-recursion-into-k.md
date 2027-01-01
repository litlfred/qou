---
# qou-5zag
$schema: bean/1.0.0
title: Carry the corrected Habiro ladder recursion into KernelConstraints and the q-Bessel table row
status: completed
type: task
priority: normal
created_at: 2026-12-28T11:10:25Z
updated_at: 2026-12-28T14:27:44Z
parent: qou-5vkl
---

Follow-up to qou-xpmj. QBetaCKRecursionKernelConstraints.lean still uses the old constant-coefficient form of HabiroLadderRecursion. The 'Hahn–Exton q-Bessel' row of notation-register-table4-data.md says the ladder coefficients are the q-Bessel coefficients, which is not proved. Restate both on top of habiroLadderRecursion_heat. Prove the q-Bessel identification, or mark it conjectural with a tracking bean.

## 2026-12-28 11:10Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 11:26Z: done on the xpmj branch (one owner card covers both)
(1) The q-Bessel row is refuted: the ladder's Taylor coefficients start 1, 0, −1, while the Hahn–Exton recursion makes c₂ a multiple of c₁. The row now calls q-Bessel a model.
(2) QOU/QBeta/LadderKernelConstraints.lean (ladder_kernel_constraints), over a commutative ring in which q and (1−q)(1−q²) are units:
- one mode is excluded;
- two modes satisfy r₁r₂ = (1−q)(1−q²) and r₁+r₂ = −(1−q³)c₃, with a formula for c₄;
- the two rates are not both bar-odd.
So the heat traces over Irr H₂ and Irr H₃ are not the ladder. The old theorems stay, with notes, because the registry and probes cite them. Close this bean when the PR merges.



## 2026-12-28 13:27Z
The owner approved the card. litlfred/qou#21293 is open, ready and with the merge manager.



## 2026-12-28 14:28Z: litlfred/qou#21293 merged
Closed.
