---
# qou-seko
$schema: bean/1.0.0
title: 'SM gap: charged-current vertex word for f f'' W, the exponent 2 and the contact range'
status: completed
type: task
priority: high
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:40Z
updated_at: 2026-12-16T16:28:06Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
W = T(2,4) exists as a knot; the vertex factor (1+o)^-2 has an underived exponent and no contact range is produced. Existing bean qou-7kxf covers exponent and range; this bean tracks the word.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/Nuclear/OneSidedVertexNormalisation.lean : TwoVertexOneSided (no instance); BraidsAndKnots/WeakDoubletTLBraid.lean

## What would discharge it
Build the W vertex word; then qou-7kxf for exponent and range. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Build Yukawa and covariant-derivative vertex words](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu1b7RxmhGk2K32kMAbr1frf)

## Source
PR 14062 §1a. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still open on main (source PRs 14055/14058/14062/14063/14071 are open, not merged). Owner-gated math; grouped on a theme card in sm-closure-cards/.


- Closed via PR #15220 merged onto `origin/main @ 4c0a8491d8b` (2026-12-16T16:28:06Z).
