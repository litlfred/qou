---
# qou-jo38
$schema: bean/1.0.0
title: 'Johansson 2001, Lemma 3.8: de-Poissonization of the Plancherel measure'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T01:55:00Z
updated_at: 2026-12-26T16:20:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-9906120v3#lemma:3.8`, cited by `QOU/Transcendental/BraidKnotOctonion/M1DescentDPPConvergence.lean`.
Only the lemma; the open rate statement of qou-k5r5 stays open.

## Done when

- [x] The mass of `lambda_1 <= x_1, ..., lambda_k <= x_k` does not increase with the number of boxes (Young's lattice, integers)
- [x] The two bounds with `mu_N, nu_N = N +- 4 sqrt(N log N)` and a constant that depends on nothing
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: proved; it imports a file of PR 18606, so its pull request opens after that one merges.

PR #18816 (head 0f002adc52), handed to the merge steward 2026-12-24. All checks passed.

## Closed 2026-12-26

PR #18816 merged 2026-12-24T15:30:33Z. Checked on main 5eab06f5c2: `QOU/Transcendental/BraidKnotOctonion/JohanssonDePoissonization.lean`. The cited-result audit on that commit lists
`arxiv-math-9906120v3#lemma:3.8` as proved.
