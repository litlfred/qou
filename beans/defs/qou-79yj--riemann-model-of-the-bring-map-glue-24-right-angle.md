---
# qou-79yj
$schema: bean/1.0.0
title: 'Riemann model of the Bring map: glue 24 right-angled hyperbolic pentagons / (2,4,5) Belyi quotient (Transcendental, backup)'
status: todo
type: task
priority: low
tags:
    - bring-foundations
    - transcendental
created_at: 2026-11-27T22:16:41Z
updated_at: 2026-11-27T22:16:41Z
parent: qou-6qbv
---

Backup, owner ruling 2026-11-27 (map-first). The chi = -6 chain starts from the finite map QOU/BringsSurface/BringMapChain.lean; the smooth surface is a model of the map. This bean is the map -> model direction: build the compact Riemann surface from the map (regular pentagons with angle pi/2, or the (2,4,5) triangle-group quotient) and show its cell structure is the map. Analytic, so it belongs in QOU/Transcendental/. Not needed by the chain. Converse direction: qou-0nr6, qou-gu23.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed; scoping starts after qou-slck.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): scoped, claim released, no code written. On main already: the surjection from the abstract (2,4,5) group onto S5 (`vonDyck245ToS5_surjective`), the trace ring of the matrix group (`BringTriangleTraces`), S5 signature (`S5GenusFourSignature`). Missing, in order: (1) discreteness of the (2,4,5) matrix group in SL2(R), arithmetically (integral traces, compact second real place); (2) a compact set whose translates cover the upper half-plane, from the (2,4,5) triangle; (3) presentation, i.e. the abstract group maps isomorphically modulo ±1 (Poincaré polygon theorem, not in Mathlib); (4) the kernel of the map to S5 acts freely, and the quotient is a compact Riemann surface (the quotient chart files of qou-gu23 are for finite groups); (5) its cells are the Bring map. Each of (1) to (3) is a file of its own; (3) is the largest. Backup route, not needed by the chi = -6 chain.
