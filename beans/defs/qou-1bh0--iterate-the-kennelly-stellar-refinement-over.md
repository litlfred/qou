---
# qou-1bh0
$schema: bean/1.0.0
title: 'Iterate the Kennelly stellar refinement over a whole triangulation (multi-vertex Kron)'
status: completed
type: task
created_at: 2026-11-29T18:40:00Z
updated_at: 2026-11-29T19:40:00Z
parent: qou-tpzf
---

PR #10404 proves one step (`StellarRefinement.stellar_exact`) and order-independence of two eliminations over a ring (`NonabelianKron.elim_comm`). Missing: Kron reduction onto S' of the Kron reduction onto S equals Kron onto S' (field version, nested subtypes), hence one refinement of every triangle at once is undone exactly; then apply to the (2,4,5) barycentric triangulation of Bring's {5,4} map and compute R between original vertices at each level (they must stay 29/60 on old edges).
## Done when
kron_trans proved; Bring level-1 stellar network defined and its old-edge resistances checked equal to 29/60.

## Progress 2026-11-29
Merged in #10408: `KronTrans.kron_trans` (nested Kron = direct Kron) and `StellarMany.stellar_refine_exact` (one refinement of all triangles undone by one Kron reduction, via `kron_independent`). Remaining: apply to the (2,4,5) triangulation of Bring's {5,4} map and check R = 29/60 on old edges at each level.
- 2026-11-29: Merged #10414 (effRes_tower, bring_tower_edge) and #10416 (SeriesSubdivision: Kron-exact series subdivision; bring_subdiv_edge gives R = 29/60 on every original edge at every level of the infinite tower). Kennelly on the 24-vertex triangulated tiling awaits a Lean table from the Bring graph-theory thread.
- 2026-11-29: Merged #10426 (StellarAll), #10427 (Kennelly on the 24-vertex lifted triangulation), #10432 (StellarTower: infinite Kennelly tower with share rule w = 1/2 min c(e)/N(e); exact Green function of the 24-vertex tiling: R = 203/1026 on ramified-ramified edges, 1459/5130 on the others, at every level). Backup option: unequal Kennelly shares c(e)/(2N(e)) per side.
