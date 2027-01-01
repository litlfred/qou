---
# qou-w7qw
$schema: bean/1.0.0
title: 'Conjecture: monoidality of the categorical Laplace transform'
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:28:48Z
updated_at: 2026-12-27T16:01:27Z
parent: qou-u3jb
---

Block conj:categorical-laplace-monoidal. Would prove it: fix the product ast_q on End_C(A) as the dual of the coproduct Delta_q under the Frobenius pairing, prove the grouplike property Delta_q exp_q(-s .) = exp_q(-s .) (x) exp_q(-s .), and deduce L[f ast_q g](s) = L[f](s) L[g](s). Would refute it: an explicit f, g in a finite-rank model where the identity fails for the dual product.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.


- 2026-12-22 drum thread: left open on purpose. This is the tracking item a case-(b) conjecture block names in `tracking:` (kdos for conj:categorical-fourier-exists, w7qw for conj:categorical-laplace-monoidal), not a result-completeness finding. Closing it would make the conjecture untracked.



## 2026-12-27 09:55Z claimed
Claimed by 'Derive shell closures and magic numbers'; re-measure PR 16125 and the MonoidAlgebra follow-up on main first.



## 2026-12-27 10:14Z refuted in finite rank
Re-measured: 16125 and its follow-up 16147 both merged on 12-20. They put the structure on R[G] with ordinary convolution, with no trace and no product on End(A), so they do not decide the conjecture.
Result: L[h] = L[f]·L[g] holds exactly when the moments tr(Xⁿh) are the q-binomial convolution of those of f and g, so the dual product is the only candidate. Let R be a domain and let X satisfy a monic polynomial, as every endomorphism in finite rank does. If any product on End(A) works, then tr(Xⁿf) = 0 for all n ≥ 1 and all f; with a nondegenerate trace pairing, X = 0. Explicit failure: rank one, f = g = 1, X ≠ 0. This holds at q = 1 too.
True: on the full dual of the coalgebra (all moment sequences) the dual product exists, and L is multiplicative and bijective onto power series. Not covered: a rigid category where X satisfies no monic polynomial.
Lean: QOU/Core/LaplaceProductObstruction. Note: docs/audits/2026-12-27-laplace-product-obstruction.md. Commit 4dfa4f2a8e (batch 2); bundle /mnt/project-files/laplace-product-2026-12-27/batch2.bundle. Proposal on the text-fix owner card: replace the conjecture by the dual-coalgebra statement plus the obstruction, and correct the blocks that use it. Keep this bean open as the tracker.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
