---
# qou-ftm4
$schema: bean/1.0.0
title: Paper figures as snapshots of live simulations (2026-11-29)
status: todo
type: epic
priority: normal
tags:
    - figures
created_at: 2026-11-29T01:18:18Z
updated_at: 2026-11-29T16:45:01Z
parent: qou-lpep
---

The paper has about 3,500 prose blocks and two figure blocks (both in brings-surface: `bring-fibre-q0-figure`, `bring-fibre-qhalf-figure`). This epic holds one bean per figure the owner named, each a live simulator plus a snapshot for the paper.

Owner rule (2026-11-29, thread "Visualize q-deformed triangle and tetrahedron"), verbatim: *"should be snapshots of live simukations"*. So each paper figure is a deterministic snapshot of a live simulator page: the simulator runs on the site, the paper carries a still taken from it at stated parameters, and the generator records the parameters and exact values in a witness. Any q is illustrative and labelled so; never the q0 pin. No machine float in the generator (exact rationals or mpmath).
Method: folio-assistant-sci skill `mathematical-illustration` (PR litlfred/folio-assistant-sci#247): placement criteria, exactness, Tufte design rules, Tufte CSS house style.
**Ask the owner before inserting any figure into the paper.** Owner chose "Not yet" on 2026-11-29 for inserting the q-triangle figures.

Related: qou-kb8t (simulator pages as declared assets), qou-p7z5 (simulator pages broken references), qou-f50c (nothing reads config.simulators), qou-i229 (published figures without provenance). Prototype figures and generator: project folder `q-triangle-visuals-2026-11-29/` (q_triangle_figures.py, witness), page https://claude.ai/artifact/VVQPfVtoruSmDJ4foSXTPQ .


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: tooling/migration. Verdict: open; platform migration or owner-gated architecture; nothing on main settles it. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.
