---
# qou-wk5l
$schema: bean/1.0.0
title: 'Figure: snapshot pipeline from live simulator to paper figure block'
status: todo
type: task
priority: high
tags:
    - figures
created_at: 2026-11-29T01:18:18Z
updated_at: 2026-11-29T01:18:18Z
parent: qou-ftm4
---

Build the one mechanism every figure below uses: open a simulator page in headless Chromium at fixed parameters (URL hash or config), take a still (SVG where the page draws SVG, else PNG at device scale 2 plus a PDF), write a witness with the parameters and exact values shown, and emit a `diagram()` figure block (pattern: `folio/quantum-observable-universe/brings-surface/bring-fibre-qhalf-figure.ts`, meta.file/altFile/generator/witness). Snapshot must be deterministic: same parameters, same bytes. Overlaps qou-kb8t / qou-p7z5 / qou-f50c (simulator pages are not wired as declared assets yet); do this after or with them.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.
