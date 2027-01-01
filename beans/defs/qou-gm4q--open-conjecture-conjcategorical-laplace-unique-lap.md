---
# qou-gm4q
$schema: bean/1.0.0
title: Open conjecture conj:categorical-laplace-unique — Laplace transform is the Frobenius-pairing mate of the coproduct
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:26:42Z
updated_at: 2026-12-27T18:02:15Z
parent: qou-u3jb
---

Block categorical-laplace-transform-unique (now conj:categorical-laplace-unique). What would prove it: put Delta_q on H_q and the Frobenius pairing into the Lean data, fix the q-convolution as the product dual to Delta_q (QIntegralTransforms.lean currently quantifies monoidal_mul over every binary operation), and prove that the categorical Laplace transform is the unique mate of Delta_q under the pairing; it depends on conj:categorical-laplace-monoidal. The current lean.ref QOU.CategoricalLaplace.unique is structure extensionality on the transform field.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.



## 2026-12-27 16:50Z claimed
Claimed by session_01Qmmkt8gPmgevR6mdNNhScP for the categorical Laplace uniqueness, Fourier existence and Fourier uniqueness on moment sequences. For gm4q, this includes the follow-up that rebuilds the structure on MonoidAlgebra after PR #16125.



## 2026-12-27 18:02Z: litlfred/qou#20895 merged
conj:categorical-laplace-unique, conj:categorical-fourier-exists and conj:categorical-fourier-unique are now proved, as propositions under the same names with prop:.
