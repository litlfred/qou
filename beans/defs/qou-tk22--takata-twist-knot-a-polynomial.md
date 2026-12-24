---
# qou-tk22
title: 'Takata math/0401068 Theorem 2.2: the saddle equations of a twist knot give its A-polynomial'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T03:20:00Z
updated_at: 2026-12-24T04:10:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0401068v1#theorem:2.2`. Files `BraidKnotOctonion/TwistKnot/SaddleEquations.lean`, `Representation.lean`.

## Done when

- [x] Theorem 2.2 over every commutative ring with m, x, y and the denominators units
- [x] The formula of Hoste and Shanahan that the source quotes: its zeros are the eigenvalue pairs (longitude, meridian) of irreducible representations of the twist knot group, over any field
- [ ] Ratchets clean, merged

Not covered: that the polynomial has no repeated factor.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.
