---
# qou-aue6
title: Prove arXiv 0906.1500 Theorem 14 in Lean (3-manifolds that are not link exteriors)
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T20:02:29Z
updated_at: 2026-12-28T21:01:19Z
parent: qou-5vkl
---

Listed by 'Complete the mass theory results, I–P' (2026-12-28) as a cited result with no complete Lean proof on main. Prove Theorem 14 of arXiv 0906.1500 as generally as possible, building on the PL and 3-manifold layers already on main.

## 2026-12-28 20:03Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 21:01Z
Proved in litlfred/qou#21414 (issue 21412): Dehn surgeries on closed braids, closed manifolds included, over any commutative ring, with the chain complex behind the formula. The merge waits for the Lean 4.35 port. Not in Lean: that every 3-manifold bounded by tori is such a surgery (Lickorish–Wallace) with this cell structure. That part is split off. Close this bean when the PR merges.
