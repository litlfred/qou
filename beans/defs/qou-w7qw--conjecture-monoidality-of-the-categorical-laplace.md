---
# qou-w7qw
$schema: bean/1.0.0
title: 'Conjecture: monoidality of the categorical Laplace transform'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:28:48Z
updated_at: 2026-12-20T12:21:22Z
parent: qou-u3jb
---

Block conj:categorical-laplace-monoidal. Would prove it: fix the product ast_q on End_C(A) as the dual of the coproduct Delta_q under the Frobenius pairing, prove the grouplike property Delta_q exp_q(-s .) = exp_q(-s .) (x) exp_q(-s .), and deduce L[f ast_q g](s) = L[f](s) L[g](s). Would refute it: an explicit f, g in a finite-rank model where the identity fails for the dual product.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.
