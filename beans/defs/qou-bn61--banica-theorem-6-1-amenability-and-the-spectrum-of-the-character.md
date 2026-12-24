---
# qou-bn61
$schema: bean/1.0.0
title: 'Banica 1998, Theorem 6.1 (Skandalis): a Woronowicz algebra is amenable iff n is in the spectrum of Re chi(u)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T00:50:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-9804015v2#theorem:6.1`, cited by `QOU/Transcendental/MathlibExt/Kesten/Banica.lean`,
which proves the version for a self-adjoint character, with the norm of the fusion graph and with
coamenability stated through the counit.

## Done when

- [x] Amenable as in the paper: the full norm equals the reduced norm (Fell absorption)
- [x] The spectrum of Re chi(u) on L^2 lies in [-n, n]
- [x] Amenable iff n is in that spectrum, for every u that generates
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-9804015v2#theorem:6.1`: `amenable_iff_mem_spectrum`, `QOU/Transcendental/MathlibExt/Kesten/SpectrumOfCharacter.lean`
