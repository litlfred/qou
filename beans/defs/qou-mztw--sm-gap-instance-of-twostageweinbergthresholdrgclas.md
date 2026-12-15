---
# qou-mztw
$schema: bean/1.0.0
title: 'SM gap: instance of TwoStageWeinbergThresholdRGClass, with its free log-lengths and multiplet counts (N-table F6)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:30Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
sin^2 theta_W runs from the derived tree value 3/8 to M_Z through two chiral thresholds (M_R, Lambda_EWB). The class fixes neither the log-lengths L_UV, L_IR nor the multiplet counts N_Phi, N_chi, N_Delta; they are free factors. Rows carried: sin^2 theta_W(M_Z), m_nu2,3 threshold, m_t focusing, m_H starting point.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/TwoStageWeinbergThresholdRG.lean : TwoStageWeinbergThresholdRGClass (no instance)

## What would discharge it
Derive L_UV, L_IR from the threshold construction (M_R, M_U) and the multiplet counts from the fibre content, then build an instance; or name each remaining factor as a premise in the N-table. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Construct SM M_R and M_U threshold](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu7pJfs7za89f2LxvXZLxGBv)

## Source
PR 14055 §3b, §6 G8; PR 14071 F6. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
