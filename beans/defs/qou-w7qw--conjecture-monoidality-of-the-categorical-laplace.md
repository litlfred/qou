---
# qou-w7qw
$schema: bean/1.0.0
title: 'Conjecture: monoidality of the categorical Laplace transform'
status: todo
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:28:48Z
updated_at: 2026-12-22T16:01:02Z
parent: qou-u3jb
---

Block conj:categorical-laplace-monoidal. Would prove it: fix the product ast_q on End_C(A) as the dual of the coproduct Delta_q under the Frobenius pairing, prove the grouplike property Delta_q exp_q(-s .) = exp_q(-s .) (x) exp_q(-s .), and deduce L[f ast_q g](s) = L[f](s) L[g](s). Would refute it: an explicit f, g in a finite-rank model where the identity fails for the dual product.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.


- 2026-12-22 drum thread: left open on purpose. This is the tracking item a case-(b) conjecture block names in `tracking:` (kdos for conj:categorical-fourier-exists, w7qw for conj:categorical-laplace-monoidal), not a result-completeness finding. Closing it would make the conjecture untracked.
