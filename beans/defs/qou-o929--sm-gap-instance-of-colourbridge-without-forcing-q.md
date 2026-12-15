---
# qou-o929
$schema: bean/1.0.0
title: 'SM gap: instance of ColourBridge without forcing q = 1'
status: completed
type: task
priority: critical
tags:
    - sm-closure
created_at: 2026-12-13T12:23:32Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
alpha_s needs the stabiliser of the 3-strand colour submodule to act as SU(3). Warning from the ledger thread: the class as stated forces q = 1 if E01 lies in the image, so an instance at generic q may be impossible as written.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/ColourBridge.lean : ColourBridge (no instance)

## What would discharge it
Restate the class so that it is consistent at q != 1 (or prove the q = 1 obstruction as a scope-(b) theorem), then instantiate from a construction of the SU(3) action (see qou-ni4b, qou-8p1x). Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Fix strong-CP and colour-bridge classes](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a)

## Source
PR 14055 §3b alpha_s, G1, G15. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main: the class has no derived instance (only a consistency witness at chosen values, where one exists). Owner-gated math; grouped on theme card 'sm-closure-cards/' (free SM factors / class restatements).

## 2026-12-15 completed
PR #14669 merged (9dd9ac056aa). Proved: the primitive-coproduct test forces (q - 1) times every bracket to vanish, so no non-abelian colour algebra has an instance at q != 1 (q_eq_one_of_primDelta_commute, ring-first). Owner card 2026-12-15 "Retire the old class": ColourBridge moved to fsh-guts; ColourBridgeQ (instantiated by the octonion colour algebra) is the only colour bridge class.
