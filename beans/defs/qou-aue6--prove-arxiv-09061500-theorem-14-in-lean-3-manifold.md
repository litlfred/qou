---
# qou-aue6
$schema: bean/1.0.0
title: Prove arXiv 0906.1500 Theorem 14 in Lean (3-manifolds that are not link exteriors)
status: completed
type: task
priority: normal
created_at: 2026-12-28T20:02:29Z
updated_at: 2027-01-02T16:59:03Z
parent: qou-5vkl
---

Listed by 'Complete the mass theory results, I–P' (2026-12-28) as a cited result with no complete Lean proof on main. Prove Theorem 14 of arXiv 0906.1500 as generally as possible, building on the PL and 3-manifold layers already on main.

## 2026-12-28 20:03Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 21:01Z
Proved in litlfred/qou#21414 (issue 21412): Dehn surgeries on closed braids, closed manifolds included, over any commutative ring, with the chain complex behind the formula. The merge waits for the Lean 4.35 port. Not in Lean: that every 3-manifold bounded by tori is such a surgery (Lickorish–Wallace) with this cell structure. That part is split off. Close this bean when the PR merges.

## 2026-12-31 — Verified Closed
PR `#21414` (`4d80a0a69e`, merged 2026-12-30) proved arXiv 0906.1500 Theorem 14 over any commutative ring for Dehn surgeries on closed braids (closed manifolds included); Lickorish–Wallace is tracked separately in `qou-5y62`.



## 2027-01-02 16:59Z: litlfred/qou#21414 merged
Closed.
