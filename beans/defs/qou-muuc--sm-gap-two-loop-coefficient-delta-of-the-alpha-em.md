---
# qou-muuc
$schema: bean/1.0.0
title: 'SM gap: two-loop coefficient delta of the alpha_EM ladder, and the instance of AlphaEmTwoLoopBlochSchwingerClass (N-table F7)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:36Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
FormCPinned q a := AlphaEmTwoLoopBlochSchwingerClass q (deltaB3 q) a; the two-loop coefficient is not derived and the class has no instance.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean, AlphaEmTwoLoopBlochSchwinger.lean

## What would discharge it
Derive delta (deltaB3) and instantiate the class; see qou-aemx (two rival conjectures) and qou-y4ay. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Derive two-loop alpha coefficient](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuGjyYWDibGNsy3jeVkwPWPM)

## Source
PR 14055 §3b alpha_EM; PR 14071 F7. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
