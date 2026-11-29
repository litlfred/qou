---
# qou-1bh0
title: 'Iterate the Kennelly stellar refinement over a whole triangulation (multi-vertex Kron)'
status: todo
type: task
created_at: 2026-11-29T18:40:00Z
updated_at: 2026-11-29T18:40:00Z
parent: qou-tpzf
---

PR #10404 proves one step (`StellarRefinement.stellar_exact`) and order-independence of two eliminations over a ring (`NonabelianKron.elim_comm`). Missing: Kron reduction onto S' of the Kron reduction onto S equals Kron onto S' (field version, nested subtypes), hence one refinement of every triangle at once is undone exactly; then apply to the (2,4,5) barycentric triangulation of Bring's {5,4} map and compute R between original vertices at each level (they must stay 29/60 on old edges).
## Done when
kron_trans proved; Bring level-1 stellar network defined and its old-edge resistances checked equal to 29/60.
