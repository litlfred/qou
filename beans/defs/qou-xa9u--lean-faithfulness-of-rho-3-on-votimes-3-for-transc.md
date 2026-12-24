---
# qou-xa9u
$schema: bean/1.0.0
title: 'Lean: faithfulness of rho_3 on V^{otimes 3} for transcendental q (cor:descartes-braid-structure item 1)'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:48Z
updated_at: 2026-12-22T10:12:41Z
parent: qou-uisz
---

Item (1) of cor:descartes-braid-structure (brings-surface) now says rho_3: B_3 -> Aut(V^{otimes 3}) is faithful for transcendental q, proved in the narrative by reduction to the reduced Burau representation at t = q^2 (Magnus-Peluso). The Lean declaration descartes_braid_structure does not formalise this. State and prove it, or cite Burau faithfulness for B_3 as a named hypothesis with -- Ref:.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T10:12Z thread "Drain the exposition backlog lane"

Settled on main. `descartes_braid_structure_faithful` proves ρ₃ injective over ℤ[q,q⁻¹] and for any q whose q⁻² generates a Laurent polynomial ring, through the Burau representation; the lean.ref `descartes_braid_structure_statement` contains it as item 1.

Read on main at 11ee557d6c; not recompiled here.
