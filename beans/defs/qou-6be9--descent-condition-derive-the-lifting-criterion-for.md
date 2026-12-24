---
# qou-6be9
$schema: bean/1.0.0
title: 'descent-condition: derive the lifting criterion for the brane tower'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:52Z
updated_at: 2026-12-22T09:45:32Z
parent: qou-uisz
---

prop:descent-condition now states: g^(n) is a Čech 2-cocycle in O_M^× with class κ_n, g^(n+1) = δa^(n)·g^(n), and A_∞ is globally consistent iff all κ_n vanish. The last item rests on citing Yekutieli's lifting criterion; its applicability to the recursive brane tower is asserted. Prove it (or reduce the block to prop:yekutieli-lifting) so the proof can lose 'sketch'.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. prop:descent-condition item 3 now defines global consistency (cocycle-making corrections b^(n) exist), so the criterion is derived, not cited: `QOU.Torsion.descent_condition_of_lifts` proves that the deviation is a kernel-valued Čech 2-cocycle, that a kernel-valued twist changes it by a coboundary, and that corrections exist exactly when it is a coboundary.
