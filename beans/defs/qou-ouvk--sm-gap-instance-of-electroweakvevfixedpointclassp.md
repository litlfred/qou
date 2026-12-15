---
# qou-ouvk
$schema: bean/1.0.0
title: 'SM gap: instance of ElectroweakVevFixedPointClassP and the vev complexity N_v (N-table F1)'
status: todo
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:31Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
v_weak = N_v m_p is asserted as the Bring-Schwinger fixed point T_EW = N_v^tree + p^-1 with N_v^tree(q) = q([2]_q/2)[4]_q[6]_q[8]_q. Neither the fixed-point equation nor the product N_v^tree is derived.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean : ElectroweakVevFixedPointClassP (no instance)

## What would discharge it
Derive N_v^tree from the T(2,4), T(2,6), T(2,8) carriers and prove the fixed point, then instantiate; else name N_v as a premise. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Derive Higgs prefactor and weak-scale integer](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuSwbMJWhDu8KNgGDJ2kt443)

## Source
PR 14055 §3b row v_weak; PR 14071 F1. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).
