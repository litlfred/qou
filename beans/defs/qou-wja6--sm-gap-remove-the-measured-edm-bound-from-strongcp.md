---
# qou-wja6
$schema: bean/1.0.0
title: 'SM gap: remove the measured EDM bound from StrongCPNearestNeighborSU3Class'
status: completed
type: task
priority: critical
tags:
    - sm-closure
created_at: 2026-12-13T12:23:33Z
updated_at: 2026-12-14T23:49:43Z
parent: qou-4iop
---

## Gap
The class carries the measured neutron-EDM bound (theta-bar < 1e-10) as a parameter. This puts an empirical value inside a formal statement, against the standing rule (no measured values in formal proofs).

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPNearestNeighborSU3.lean : StrongCPNearestNeighborSU3Class

## What would discharge it
Restate the class with a structural hypothesis (or none); move the 1e-10 comparison to the empirical-comparison column. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Fix strong-CP and colour-bridge classes](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a)

## Source
coordinator brief 2026-12-13; PR 14055 §3b theta_QCD. Epic qou-4iop, milestone qou-htfv.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. StrongCPNearestNeighborSU3Class in folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPNearestNeighborSU3.lean now carries an abstract loop factor (derived bound theta-bar_eff^2 <= loopFactor^2); the header states "No measured bound enters the class; the neutron-EDM comparison is a comparison column", and no 1e-10 literal remains in the file.
