---
# qou-i7ip
$schema: bean/1.0.0
title: Basis-free block determinants on M × M (shears, swap, block-triangular)
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T15:41:17Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-rtxm
---

Unblocks qou-wdkt without a Matrix file. Over a commutative ring and M free finite: det of the shear (a,b) |-> (a+Tb, b) is 1 (commutator of block shears on M^3), det of the swap is (-1)^finrank, det[[A,B],[0,1]] = det A, det[[0,1],[C,D]] = (-1)^n det C. Proved with LinearMap.det_comp, det_prodMap, det_conj, det_smul only.


2026-12-22: done on branch claude/two-term-torsion-2026-12-22 (523d9a84195), QOU/Algebra/BlockDetProd.lean, standard axioms, matrix-use ratchet unchanged. Used by QOU/Algebra/TwoTermTorsion.lean (qou-wdkt).

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): `folio/quantum-observable-universe/lean/QOU/Algebra/BlockDetProd.lean` is present on `origin/main` with `0` `sorry` and consumed by `QOU/Algebra/TwoTermTorsion.lean` (`qou-wdkt`).
