---
# qou-wja6
$schema: bean/1.0.0
title: 'SM gap: remove the measured EDM bound from StrongCPNearestNeighborSU3Class'
status: todo
type: task
priority: critical
tags:
    - sm-closure
created_at: 2026-12-13T12:23:33Z
updated_at: 2026-12-13T12:23:33Z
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
