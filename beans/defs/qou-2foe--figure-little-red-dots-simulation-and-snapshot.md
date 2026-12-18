---
# qou-2foe
$schema: bean/1.0.0
title: 'Figure: little red dots simulation and snapshot'
status: completed
type: task
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:20Z
updated_at: 2026-12-15T01:40:00Z
parent: qou-ftm4
---

A live simulation of the little red dots (LRD) reading and a snapshot for the paper. Corpus home: the LRD aeon route of bean qou-jocz (nucleon threshold and two-nucleon window in q), probes `computations/probes/nucleon_pair_edge_exact_probe.py` and `nucleon_pair_window_q_scan_probe.py`, project notes `lrd-aeon-2026-11-28/`. No content block names little red dots yet (grep of the folio, 2026-11-29), so the placement waits on where qou-jocz lands. Physics enters only at the comparison with JWST observations; the simulation itself is the model.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

## Summary of Changes

2026-12-15: done in PR #14558 (merged): exact simulator, sympy mirror, snapshot with provenance; simulator and snapshot on the site only (owner chose site only).
