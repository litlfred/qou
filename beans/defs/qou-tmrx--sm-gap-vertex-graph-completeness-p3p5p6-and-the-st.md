---
# qou-tmrx
$schema: bean/1.0.0
title: 'SM gap: vertex graph completeness P3/P5/P6 and the strand bound N (N-table F13)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:49Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
Completeness needs a fixed strand bound N (P3), stabilisation past N (P5) and a decoration by charge, doublet and colour (P6); none is established. At n = 3 higher actions add no classes, only h-degree.

## Lean class / file
computations/probes/vertex_graph_enumeration (PR 14058)

## What would discharge it
Fix N with proof of stabilisation, define the decoration, compare with the Hilbert-series count. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Enumerate SM terms from vertex graph (Opus)](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuVDYazWn77QZaiwpoE1SEsZ)

## Source
PR 14058 §5; PR 14071 F13. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
