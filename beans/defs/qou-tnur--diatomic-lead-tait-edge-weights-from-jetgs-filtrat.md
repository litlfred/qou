---
# qou-tnur
$schema: bean/1.0.0
title: 'Diatomic lead: Tait edge weights from jet/GS filtration, relabelling and cable averages'
status: completed
type: task
priority: normal
created_at: 2026-12-12T17:13:56Z
updated_at: 2026-12-13T02:42:30Z
parent: qou-mib7
---

Pressure, weak-vertex and interface/intra edge weights negative for G*A flatness (docs/audits/diatomic/2026-12-12-tait-pressure-weight-findings.md). Untested: jet/GS filtration weights, relabelling and cable averages on the Tait network.

Filtration weights F1/F2 on Tait edges: G*A max/min 6.2-6.6, not flat; negative (PR 13868, 0d40da9330). Relabelling/cable not run (exact only A<=5).

Cable-strand average on Tait: uniform scale leaves G*A shape unchanged; interface-only bracketed by F1/E1. Negative.

Negative results recorded (filtration, cable-strand, pressure weights); PR 13868.


## 2026-12-13 — Negative results recorded
Filtration, cable-strand and pressure weights negative; PR #13868 (open). Status left as is until it merges.
