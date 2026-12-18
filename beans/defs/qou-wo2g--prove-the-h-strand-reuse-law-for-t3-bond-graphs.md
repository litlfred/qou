---
# qou-wo2g
$schema: bean/1.0.0
title: 'Prove the h⁶ strand-reuse law for T3 bond graphs with a remainder uniform in A'
status: todo
type: task
priority: normal
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-qdpz
---

Exact traces (prism, K₃,₃, all 5 cubic graphs at A=8; nucleus-3d-probes/RESULTS-route-C.md) obey L_A = |E|L₂ − (3/4)P(h⁶+h⁷) + O(h⁸), P = Σ_v C(d_v,2). #10474 proves consequences assuming it (no A^{-1/3} term).

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Expansion proved from trace lemmas with an A-uniform remainder.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Not done. `QOU/Nuclear/T3BondCountStrandReuse.lean` proves the strand-reuse COUNT identities, which are exact and combinatorial. The h^6/h^7 expansion with an A-uniform remainder is not in Lean.
