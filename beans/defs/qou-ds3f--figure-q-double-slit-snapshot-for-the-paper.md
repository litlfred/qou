---
# qou-ds3f
$schema: bean/1.0.0
title: 'Figure: q-double slit snapshot for the paper'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:20Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

Snapshot of the existing q-double-slit simulator for the paper. Live pages: `simulators/q_double_slit.html`, `simulators/qou_double_slit_visualizer.html`, `simulators/double_slit_simulator.html`; Python `simulations/q_double_slit.py` (check it for float64 before reuse: NO-FLOAT64 rule). Blocks: `folio/quantum-observable-universe/observations/q-double-slit.md`, `double-slit-analytical.md`, `double-slit-two-modes.md`, `double-slit-massive-pattern.md`, `folio/quantum-observable-universe/brings-surface/photon-wavefront-example.md`. Small multiples across q, with q = 1 (the classical pattern) as the grey reference.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14541 (merged): exact simulator, sympy mirror, snapshot with provenance; inserted after double-slit-massive-pattern (owner yes).
