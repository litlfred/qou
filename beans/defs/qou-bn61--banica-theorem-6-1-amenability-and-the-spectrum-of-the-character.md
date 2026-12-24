---
# qou-bn61
title: 'Banica 1998, Theorem 6.1 (Skandalis): a Woronowicz algebra is amenable iff n is in the spectrum of Re chi(u)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T00:50:00Z
updated_at: 2026-12-24T00:50:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-9804015v2#theorem:6.1`, cited by `QOU/Transcendental/MathlibExt/Kesten/Banica.lean`,
which proves the version for a self-adjoint character, with the norm of the fusion graph and with
coamenability stated through the counit.

## Done when

- [ ] Amenable as in the paper: the full norm equals the reduced norm (Fell absorption)
- [ ] The spectrum of Re chi(u) on L^2 lies in [-n, n]
- [ ] Amenable iff n is in that spectrum, for every u that generates
- [ ] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.
