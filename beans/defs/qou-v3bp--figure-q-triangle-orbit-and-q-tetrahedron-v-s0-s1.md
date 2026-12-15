---
# qou-v3bp
$schema: bean/1.0.0
title: 'Figure: q-triangle orbit and q-tetrahedron (V = s0 s1^-1)'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:18Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

Exact orbit of V = σ₀σ₁⁻¹ in H₃ (V³ = 1 + h²V − h²V²) on the plane A+B+C=1, small multiples at q = 1, 6/5, 4/3, 3/2; θ(q) curve over φ⁻¹<q<φ. Optional, as a labelled construction only: the curved hyperbolic triangle (area 3θ−2π) and the curved-facet q-tetrahedron (cos dihedral = (1+h²)/(3+h²); ideal regular at q→φ). Generator and witness exist in the project folder `q-triangle-visuals-2026-11-29/`; port into `computations/` and make a live page with a q slider.
Candidate placements: `folio/quantum-observable-universe/braids-and-knots/pion-half-figure-eight.md` (the word IS V), `folio/quantum-observable-universe/braids-and-knots/figure-eight-reeb-theta-value.md` (θ(q) curve), `folio/quantum-observable-universe/braids-and-knots/fundamental-knots-operator-basis.md` (k=2 figure-eight, k=3 Borromean), `folio/quantum-observable-universe/brings-surface/photon.md` (V³ factorisation). Owner said "Not yet" to insertion on 2026-11-29.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14531 (merged): exact simulator, sympy mirror, snapshot with provenance; inserted after prop:pion-half-figure-eight-proof (owner yes).
