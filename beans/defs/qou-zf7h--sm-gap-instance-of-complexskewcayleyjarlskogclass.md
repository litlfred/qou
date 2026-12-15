---
# qou-zf7h
$schema: bean/1.0.0
title: 'SM gap: instance of ComplexSkewCayleyJarlskogClass and the CKM texture parameters a_u, a_d, c_d, w_23 (N-table F9)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:34Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
The CKM matrix is asserted to be a nearest-neighbour complex skew-Cayley rotation with one common scale; the four texture parameters are free.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/ComplexSkewCayleyJarlskog.lean : ComplexSkewCayleyJarlskogClass (no instance)

## What would discharge it
Derive the texture parameters from the generation bridge (qou-juq8) and flavour basis (qou-pj82), then instantiate. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Derive CKM and PMNS texture parameters](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuCcZ739hBRBozRPVB7VWyad)

## Source
PR 14055 §3b CKM; PR 14071 F9. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
