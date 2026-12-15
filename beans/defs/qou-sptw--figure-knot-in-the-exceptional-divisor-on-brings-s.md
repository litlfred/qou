---
# qou-sptw
$schema: bean/1.0.0
title: 'Figure: knot in the exceptional divisor on Bring''s surface'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:19Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

Show a knot (the braid closure) sitting in the exceptional divisor S_p ≅ P¹ over a point p of Bring's surface, and the approach of a path to the divisor. Blocks: `folio/quantum-observable-universe/brings-surface/approach-to-exceptional-divisor.md`, `folio/quantum-observable-universe/braids-and-knots/meridian-exceptional-divisor-note.md`, `folio/quantum-observable-universe/brings-surface/brings-smoothness-resolution.md`. Live page: extend `simulators/brings_surface.html` or `simulators/quantum_brings_surface.html` with a blow-up view at a chosen point.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14566 (merged): exact simulator, sympy mirror, snapshot with provenance; inserted after sec:approach-to-exceptional-divisor, sigma_0^2 Hopf link, schematic base (owner yes).
