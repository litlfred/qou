---
# qou-hwuu
$schema: bean/1.0.0
title: 'SM gap: loop bound on theta-bar beyond tree level'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:33Z
updated_at: 2026-12-16T16:28:06Z
parent: qou-4iop
---

## Gap
theta-bar_tree = 0 for the skew-Cayley form is proved conditionally; no bound on the loop correction exists.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPNearestNeighborSU3.lean, ThetaQcdFramingCp.lean

## What would discharge it
Prove a loop-order bound on theta-bar from the skew-Cayley structure (no measured value), then instantiate the class. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Fix strong-CP and colour-bridge classes](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a)

## Source
PR 14055 §3 row 24, row 4; qou-tcpx. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.


- Closed via PR #15229 merged onto `origin/main @ 4c0a8491d8b` (2026-12-16T16:28:06Z).
