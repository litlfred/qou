---
# qou-tk22
$schema: bean/1.0.0
title: 'Takata math/0401068 Theorem 2.2: the saddle equations of a twist knot give its A-polynomial'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T03:20:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0401068v1#theorem:2.2`. Files `BraidKnotOctonion/TwistKnot/SaddleEquations.lean`, `Representation.lean`.

## Done when

- [x] Theorem 2.2 over every commutative ring with m, x, y and the denominators units
- [x] The formula of Hoste and Shanahan that the source quotes: its zeros are the eigenvalue pairs (longitude, meridian) of irreducible representations of the twist knot group, over any field
- [x] Ratchets clean, merged

Not covered: that the polynomial has no repeated factor.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-0401068v1#theorem:2.2`: `takata_theorem_2_2`, `BraidKnotOctonion/TwistKnot/SaddleEquations.lean`
