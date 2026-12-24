---
# qou-grt2
$schema: bean/1.0.0
title: 'Lean: Garoufalidis Theorem 3.2, the module of tetrahedron indices (rank 2 and rank 1), over any commutative ring'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T00:10:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-1208.1663v2#theorem:3.2`, cited by `QOU/Nuclear/TetIndexTriality.lean`, which proves part (c)
for the one function `I_Delta` only.

## Done when

- [x] (a) solutions of the two recursions with the parity condition are free of rank 2, by the values at (0,0) and (0,1), and each is q-holonomic
- [x] (b) the q-positive ones are free of rank 1, by the value at (0,0)
- [x] (c) triality for every solution; (d) the two three-term recursions for every solution
- [x] over R((q)) for any commutative ring R, no sorry, no new axiom

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1208.1663v2#theorem:3.2`: `tetrahedron_index_module`, `BraidKnotOctonion/TetrahedronIndexModule.lean`
