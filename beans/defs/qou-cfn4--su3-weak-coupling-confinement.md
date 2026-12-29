---
# qou-cfn4
$schema: bean/1.0.0
title: 'SU(3) confinement at weak coupling and in the continuum limit'
status: todo
type: task
priority: normal
tags:
    - sm-8fold-open
created_at: 2026-12-26T16:40:00Z
updated_at: 2026-12-29T09:05:00Z
parent: qou-f2xg
---

Open problem; this bean records what is known not to work. A fixed decay rate up to the topological point is impossible (`cubical_no_decay`). Triality and positivity alone cannot suffice: Z/3 gauge theory in four dimensions has length-governed decay at weak coupling (Cao, arXiv 2001.05627). An argument must use the non-abelian group.

Done when: a statement at weak coupling is proved, or a precise reduction to a named conjecture is recorded.

Owner thread: "Prove confinement beyond strong coupling". Note: docs/audits/2026-12-26-confinement-volume-uniform-area-law.md. Rules: no fitting, no measured values, literature first.

- 2026-12-28: two results that narrow the question, in Lean, with no claim at weak coupling. An action quadratic in the field gives no pull in three space dimensions (`StaticEnergyQuadraticAction.static_pair_le`), so a proof has to use the terms beyond quadratic order. The strong-coupling area law holds on the lattice A₄* of row N64 for 0 ≤ beta ≤ 1/18 (`SU3AStarAreaLaw.su3_astar_area_law`). Note: docs/audits/2026-12-28-gauge-action-and-the-pull.md.

- 2026-12-28: the area law for SU(3) holds at every beta ≥ 0 on a lattice of fixed width n, with base 1 - e^(-3 beta n/2) (`SU3SlabAreaLaw.su3_slab_area_law`, PR 21481). The rate tends to zero with n. What is missing for the full lattice is a bound on the cost of a centre vortex that does not grow with the width (Mack and Petkova 1979). Note: docs/audits/2026-12-28-confinement-every-coupling-fixed-width.md.

- 2026-12-29: the area law for SU(3) holds on the full four-dimensional lattice for 0 ≤ beta ≤ 3/10, uniformly in the volume (`SU3WilsonAreaLaw.su3_time_layer_area_law`, PR 21511; before: 1/12). The proof uses decay in one slice of time links that is uniform in the spatial links (Durhuus and Fröhlich 1980). This cannot reach weak coupling: with trivial spatial links a slice is the three-dimensional principal chiral model, which orders at large beta (Fröhlich, Simon and Spencer 1976). What is missing is that the typical spatial background is disordered enough. Note: docs/audits/2026-12-29-confinement-time-layers.md.
