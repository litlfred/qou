---
# qou-bh01
$schema: bean/1.0.0
title: 'Baez-Huerta 2010, Theorem 1: F + F* is the exterior algebra of K^5 as a representation'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T01:50:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-0904.1556v2#theorem:1`, cited by `QOU/StandardModel/Su3Su2U1Z6GroupAndCommutant.lean`.

## Done when

- [x] The map F + F* -> exterior algebra, for GL1 x SL2 x SL3, over any commutative ring
- [x] It is unitary and commutes with the group; the map to SL5 has determinant 1 and is unitary
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-0904.1556v2#theorem:1`: `exterior_five`, `BraidKnotOctonion/SU5Representation.lean`
