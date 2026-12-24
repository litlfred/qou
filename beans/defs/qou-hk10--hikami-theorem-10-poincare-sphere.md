---
# qou-hk10
title: 'Hikami 2005, Theorem 10: the quantum invariant of the Poincare sphere and the Eichler integral'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T02:10:00Z
updated_at: 2026-12-24T02:10:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-ph-0405028v2#theorem:10`, cited by
`QOU/Transcendental/BraidKnotOctonion/KeystoneLRAmplitudeReal.lean`. Only the theorem; nothing about the keystone.

Checked numerically for N = 2..7: with the surgery presentation centre 0, legs -2, 3, 5 the
Reshetikhin-Turaev sum equals the right side of (5.5).

## Done when

- [ ] The invariant is defined by the surgery sum, not by formula (2.11)
- [ ] The finite identity over a commutative ring with a root of unity
- [ ] The value of the quadratic Gauss sum, with its phase
- [ ] The limit of the Eichler integral at 1/N
- [ ] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.
