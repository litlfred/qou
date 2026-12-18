---
# qou-6tx5
$schema: bean/1.0.0
title: 'SM gap (rows 5-20): Lean operator definitions for the fermion kinetic and gauge-current rows'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:47Z
updated_at: 2026-12-16T16:28:06Z
parent: qou-4iop
---

## Gap
The completeness file holds labels, an injective multi-index map and counting identities; no Lagrangian or operator definition for rows 1-27.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean

## What would discharge it
Define the Dirac/Weyl kinetic operator on Lambda^even K^5 and the gauge currents; connect to the labels. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Wire SM-36 rows to real operators](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuPvi5qfCvLafU9oXy1Vj3T4)

## Source
PR 14055 §4 structural finding. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.


- Closed via PR #15220 merged onto `origin/main @ 4c0a8491d8b` (2026-12-16T16:28:06Z).
