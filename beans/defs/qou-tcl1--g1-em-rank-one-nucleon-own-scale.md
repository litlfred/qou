---
# qou-tcl1
title: 'G1: EM rank-1 term of m_n − m_p with its own scale'
status: todo
type: task
priority: high
tags:
    - compute-accuracy
    - term-completeness
created_at: 2026-11-27T20:25:00Z
updated_at: 2026-11-27T20:25:00Z
parent: qou-tcl0
---

Mass facade covers braid + flavour rank-1 on the nucleon block, misses (em, T=1/2, r=1) (Lean massFacade_misses_em). #9654: one map E for flavour and EM forces ratio 85.8, rejected; the ledger says the two rank-1 entries are independent reduced matrix elements (nucleon_rank_one_entries), so EM needs its own derived scale. Coordinate with the neutron-proton split thread.

## 2026-12-03 — shared cell length (PR #10962, issue #10960)
Criterion N: sector normalisation (q=1 limit −1/3); [2]^3 row (E07 −0.757) fails. H-cell (Lean SharedCellCoulomb, no instance): EM(n−p)/ΔE_C(3He−3H) = −3^(1/3)/3, c-free. Arms −0.456 / −0.398 MeV; c-free × measured split −0.367 MeV, short of −0.58..−1.30. Scope (a). Open: strand self-energy, magnetic term. Audit docs/audits/2026-12-03-np-em-shared-cell-length.md.
