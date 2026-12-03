---
# qou-qcip
title: 'Constructive 4: hyperbolic volume via Bloch-group class instead of real integrals'
status: todo
type: task
priority: normal
tags:
    - constructive
created_at: 2026-11-27T14:50:13Z
updated_at: 2026-12-03T13:40:00Z
parent: qou-dk7p
---

Doc item 4. 101 files (Hyperbolic*, Orthoscheme*, Lobachevsky, Mostow). Options 4.1 Bloch-group class with algebraic shapes, regulator at comparison (recommended; joins dilog-Bloch thread); 4.2 exact gluing/Ptolemy variety; 4.3 label post-wall. Coordinate with knot-volume thread.


## 2026-12-03 — 2–3 Pachner invariance (PR #10918, issue #10917, branch claude/dk7p-volume-baseRing-2026-12-03 @ 03654430e)
Option 4.1 is already realised on main (algebraic classes: PreArchimedeanBloch, WhiteheadBlochClass, TwistKnotNahm, NeumannZagierBloch; regulator behind the wall: Transcendental/MassTheory/NahmRegulator). Boundary audit: 0 modules outside use an analytic API; 31 of 41 Hyperbolic/Orthoscheme/Lobachevsky/Mostow files are under QOU/Transcendental. New: QOU/MassTheory/TriangulationBlochClass.lean (shapeClass_pachner23, regVolume_pachner23, regVolume_sum, 4₁ and Whitehead classes in B(F)); lean-direct exit 0, axioms propext/Classical.choice/Quot.sound. Open: Confinement/MostowRigidity.lean still has a `volume : ℝ` class field outside the wall (no analytic API, so not counted); restating it as (B(F) class, regulator symbol) changes an existing statement — owner call. Audit: docs/audits/2026-12-03-dk7p-volume-baseRing-triage.md.
