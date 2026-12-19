---
# fx2l
$schema: bean/1.0.0
title: 'Lean: bc(F) = k(F) + n(F) − 2g(F) with 0 ≤ g(F) ≤ 4 for every edge subset'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:49:28Z
updated_at: 2026-12-19T02:06:49Z
parent: qou-tpzf
---

BringDartRibbon.lean checks the identity on five subsets. The general statement (for all 2^60 subsets) needs a proof, not decide: the boundary count of a spanning ribbon subgraph and Euler's formula on the ribbon surface, plus monotonicity of genus under adding edges. Also the general partial-dual face identity (σ₀σ₁|_W)σ₁ = σ₀σ₁|_{E∖W}, checked only for one tree.


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `tpzf` named no bean (dangling). The only bean whose id ends in `tpzf` is `qou-tpzf` (graph theory on the Bring map), which matches this bean's Bring-graph subject. Re-pointed to `qou-tpzf`.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-19 — completed (thread "Drain work items on epics")
PR #15379 (merge 3fa8048f39) proves on main, ring-first and sorry-free: partial_dual_perm_general / partial_dual_faces_all_subsets (the general partial-dual face identity for every W) and bring_ribbon_euler_and_genus_bounds_all_subsets (bc(F)+2g(F)=k(F)+n(F), monotone genus, 0 = g(∅) ≤ g(F) ≤ g(univ) = 4 for all 2^60 subsets). Both asks of this bean are met.
