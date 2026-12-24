---
# qou-rs38
$schema: bean/1.0.0
title: 'Ramis-Sauloy math/0611521 Theorem 3.8: convergent solutions of a one-level q-difference equation and the q-Borel values'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T03:30:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0611521v1#theorem:3.8`, cited in `QCalculus/QBorelKernel.lean` and `QBorelKernelLevel.lean`.

The statement needs one more condition. The source uses the Laurent coefficients `t_n` of `theta^delta` and
takes them to be nonzero. For `delta = 3` the coefficient `t_0` is the theta function of the hexagonal lattice in
`1/q`, which is zero at `q = -exp(pi / sqrt 3)`. There `U = U_0` has zero q-Borel values, but the equation has no
convergent solution.

## Done when

- [x] The criterion and the completeness of the invariants, for every kernel with nonzero coefficients
- [x] The coefficients of `theta^delta` are such a kernel when they are nonzero; real q > 1 is covered
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-24: proved in `QOU/Transcendental/MathlibExt/QBorelLevel/`, over any normed field with a primitive root of unity of order delta, Banach spaces, standard axioms only. Waiting for the pull request after 18606.

2026-12-24: in PR https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf), handed to the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18707 (head 3ecee693cf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-0611521v1#theorem:3.8`: `ramis_sauloy_theorem_3_8`, `QOU/Transcendental/MathlibExt/QBorelLevel/RamisSauloy.lean`
