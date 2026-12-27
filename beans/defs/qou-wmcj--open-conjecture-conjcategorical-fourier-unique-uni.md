---
# qou-wmcj
$schema: bean/1.0.0
title: 'Open conjecture conj:categorical-fourier-unique — uniqueness of the categorical Fourier transform up to monoidal isomorphism'
status: todo
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:26:42Z
updated_at: 2026-12-08T00:26:42Z
parent: qou-u3jb
targets:
    - 'conj:categorical-fourier-unique'
    - 'conj:categorical-fourier-exists'
    - 'conj:categorical-laplace-unique'
---

Block categorical-fourier-transform-unique (now conj:categorical-fourier-unique). What would prove it: after the QIntegralTransforms structure repair (fixed q-convolution; see the work item for conj:categorical-fourier-exists), prove that a Fourier transform intertwining the fixed q-convolution with the pointwise product and preserving the Peter-Weyl projections is determined by the Laplace transform (F.project j = L.transform . (-i xi_j)), and combine with uniqueness of the Laplace transform (conj:categorical-laplace-unique). The current lean.ref QOU.CategoricalFourier.unique is structure extensionality only.
