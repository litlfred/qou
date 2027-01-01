---
# qou-wmcj
$schema: bean/1.0.0
title: Open conjecture conj:categorical-fourier-unique — uniqueness of the categorical Fourier transform up to monoidal isomorphism
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-08T00:26:42Z
updated_at: 2026-12-27T18:02:16Z
parent: qou-u3jb
---

Block categorical-fourier-transform-unique (now conj:categorical-fourier-unique). What would prove it: after the QIntegralTransforms structure repair (fixed q-convolution; see the work item for conj:categorical-fourier-exists), prove that a Fourier transform intertwining the fixed q-convolution with the pointwise product and preserving the Peter-Weyl projections is determined by the Laplace transform (F.project j = L.transform . (-i xi_j)), and combine with uniqueness of the Laplace transform (conj:categorical-laplace-unique). The current lean.ref QOU.CategoricalFourier.unique is structure extensionality only.



## 2026-12-27 16:50Z claimed
Claimed by session_01Qmmkt8gPmgevR6mdNNhScP for the categorical Laplace uniqueness, Fourier existence and Fourier uniqueness on moment sequences. For gm4q, this includes the follow-up that rebuilds the structure on MonoidAlgebra after PR #16125.



## 2026-12-27 18:02Z: litlfred/qou#20895 merged
conj:categorical-laplace-unique, conj:categorical-fourier-exists and conj:categorical-fourier-unique are now proved, as propositions under the same names with prop:.
