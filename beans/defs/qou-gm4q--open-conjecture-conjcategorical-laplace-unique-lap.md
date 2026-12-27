---
# qou-gm4q
$schema: bean/1.0.0
title: Open conjecture conj:categorical-laplace-unique — Laplace transform is the Frobenius-pairing mate of the coproduct
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:26:42Z
updated_at: 2026-12-20T12:21:22Z
parent: qou-u3jb
targets:
    - 'conj:categorical-laplace-unique'
    - 'conj:categorical-laplace-monoidal'
---

Block categorical-laplace-transform-unique (now conj:categorical-laplace-unique). What would prove it: put Delta_q on H_q and the Frobenius pairing into the Lean data, fix the q-convolution as the product dual to Delta_q (QIntegralTransforms.lean currently quantifies monoidal_mul over every binary operation), and prove that the categorical Laplace transform is the unique mate of Delta_q under the pairing; it depends on conj:categorical-laplace-monoidal. The current lean.ref QOU.CategoricalLaplace.unique is structure extensionality on the transform field.



2026-12-20: owner card "Open it, rebase on Mathlib". PR #16125 (no-go + R[G] model); a follow-up PR rebuilds the structure on MonoidAlgebra.
