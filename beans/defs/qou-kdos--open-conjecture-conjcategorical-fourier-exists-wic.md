---
# qou-kdos
$schema: bean/1.0.0
title: Open conjecture conj:categorical-fourier-exists — Wick-rotated Laplace transform is a categorical Fourier transform
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:26:42Z
updated_at: 2026-12-27T18:02:16Z
parent: qou-u3jb
---

Block categorical-fourier-transform-exists (now conj:categorical-fourier-exists). What would prove it: repair CategoricalLaplace / CategoricalFourier in QOU/Core/QIntegralTransforms.lean so the q-convolution is one fixed field or parameter (the product dual to Delta_q), not quantified over every binary operation (with the current monoidal_mul and monoidal_unit every CategoricalLaplace is the identity, and CategoricalFourier.project_const shows every projection is constant); type spectral values over the categorical-coordinate ring R[i, q^{±1}] and set s = -i xi; carry the Markov-trace pairing as data so F[f](xi) = tr_M(exp_q(i xi .) f) can be stated; then prove F[f](xi) = L[f](-i xi) and the conditional convolution property from conj:categorical-laplace-monoidal, and restore the block to a proposition with lean.ref QOU.CategoricalFourier.exists.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.


- 2026-12-22 drum thread: left open on purpose. This is the tracking item a case-(b) conjecture block names in `tracking:` (kdos for conj:categorical-fourier-exists, w7qw for conj:categorical-laplace-monoidal), not a result-completeness finding. Closing it would make the conjecture untracked.



## 2026-12-27 16:50Z claimed
Claimed by session_01Qmmkt8gPmgevR6mdNNhScP for the categorical Laplace uniqueness, Fourier existence and Fourier uniqueness on moment sequences. For gm4q, this includes the follow-up that rebuilds the structure on MonoidAlgebra after PR #16125.



## 2026-12-27 18:02Z: litlfred/qou#20895 merged
conj:categorical-laplace-unique, conj:categorical-fourier-exists and conj:categorical-fourier-unique are now proved, as propositions under the same names with prop:.
