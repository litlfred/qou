---
# qou-mrt7
$schema: bean/1.0.0
title: 'Morita 2014, Theorem 7.1: connection formula of the divergent series 2phi0(0,0;-;q,x)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T02:35:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-1404.2541v1#theorem:7.1`. The statement was checked by hand: Borel transform, Laplace sum, and
the two theta factors agree with the paper.

## Done when

- [x] The q-Borel series sums to the product, and the q-Laplace sum over the spiral converges
- [x] The connection formula, for complex q with 0 < |q| < 1
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1404.2541v1#theorem:7.1`: `morita_theorem_7_1`, `QOU/Transcendental/BraidKnotOctonion/MoritaConnection.lean`
