---
# qou-aaaw
$schema: bean/1.0.0
title: 'SM gap: provenance of the seesaw exponent k = 14 (N-table F2, labelled Fit)'
status: completed
type: task
priority: critical
tags:
    - sm-closure
created_at: 2026-12-13T12:23:35Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
M_R^(k) = M_Z (q0^2 - 1)^-k with k = 14; k = 12 was excluded using a cosmological mass bound, so k is selected against a measured value. k = 14 is the shared threshold of the flavour, running and Higgs groups.

## Lean class / file
bring-a4-seesaw-pmns-comparison block; folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean

## What would discharge it
Derive k from structure (strand or genus count, preregistered, no measured bound in the selection), or keep it named as a Fit in the N-table. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Construct SM M_R and M_U threshold](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu7pJfs7za89f2LxvXZLxGBv)

## Source
PR 14055 §3b.3; PR 14071 F2. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
