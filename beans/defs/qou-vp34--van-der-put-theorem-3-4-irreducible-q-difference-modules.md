---
# qou-vp34
$schema: bean/1.0.0
title: 'van der Put math/0612592 Theorem 3.4: the irreducible q-difference modules over C({z})'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T07:50:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0612592v1#theorem:3.4`, cited by `QOU/Mass/BindingScalarKernelParityExclusion.lean`. The survey defers the
proof to van der Put and Reversat.

Plan: the convergent Laurent series over a domain with an absolute value, so no analysis is needed. Irreducible and pure:
the valuations modulo n. Isomorphism: the operator Phi^n and one coefficient. Classification: a power series solution at the
first edge of the Newton polygon, with a geometric majorant. No scored value uses the theorem.

## Done when

- [ ] E(c z^{t/n}) is pure of slope t/n and irreducible
- [ ] E(c1 z^{t/n}) and E(c2 z^{t/n}) are isomorphic if and only if c1^n = c2^n, for |q|^{1/n} < |c| <= 1
- [ ] Every irreducible q-difference module is one of them
- [ ] No sorry, standard axioms only, ratchets clean, merged

PR #18838 (head 1f3537d090), handed to the merge steward 2026-12-24. All checks passed.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged PR #18838 (`61960b8c24`, merged 2026-12-24T12:41:56Z): van der Put Theorem 3.4 proved in Lean and landed on `origin/main`.
