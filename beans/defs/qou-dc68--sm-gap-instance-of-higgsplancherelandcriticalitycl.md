---
# qou-dc68
$schema: bean/1.0.0
title: 'SM gap: instance of HiggsPlancherelAndCriticalityClass and the Higgs prefactor 1/6 (N-table F4)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:31Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
m_H rests on 6 m_H^(0) = [3]_q v (spin-1 Plancherel ratio) and lambda(M_R) = h_A^2/24. The prefactor 1/6 and the starting quartic are not derived.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean : HiggsPlancherelAndCriticalityClass (no instance)

## What would discharge it
Derive the 1/6 from the Plancherel ratio of the (3)-idempotent and the quartic boundary value, then instantiate. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Derive Higgs prefactor and weak-scale integer](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuSwbMJWhDu8KNgGDJ2kt443)

## Source
PR 14055 §3b row m_H, S11; PR 14071 F4. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).

## 2026-12-15 completed
PR #14071 merged (owner card T2 "Name them in the N-table"): the free SM factors F1-F13 are named premises in the N-table (not counted), k = 14 shown openly as a fit, N51 relabelled a selected constant. Deriving any of them is new work, not this item.
