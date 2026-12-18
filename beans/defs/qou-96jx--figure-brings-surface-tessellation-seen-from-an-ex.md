---
# qou-96jx
$schema: bean/1.0.0
title: 'Figure: Bring''s surface tessellation seen from an exceptional-divisor point'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:19Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

Bring's surface tessellation (the regular {5,4} tiling picture), drawn from the viewpoint of the exceptional-divisor point (that point at the centre of the hyperbolic disk), so the local picture at the blow-up is visible. Blocks: `folio/quantum-observable-universe/brings-surface/brings-realisations.md`, `folio/quantum-observable-universe/brings-surface/bring-discrete-sunset.md`, `folio/quantum-observable-universe/brings-surface/brings-smoothness.md`. Live page: `simulators/brings_surface.html` (described by `folio/quantum-observable-universe/observations/brings-surface-simulator.md`). Pair with the exceptional-divisor knot figure.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14564 (merged): exact simulator, sympy mirror, snapshot with provenance; inserted after rem:brings-smoothness; branch point computed exactly as an edge midpoint (owner yes).
