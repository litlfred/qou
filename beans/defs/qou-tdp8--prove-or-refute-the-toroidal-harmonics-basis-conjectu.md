---
# qou-tdp8
$schema: bean/1.0.0
title: 'Prove or refute the toroidal-harmonics basis conjecture (conj:qbeta-toroidal-harmonics-basis)'
status: scrapped
type: task
priority: normal
tags:
    - result-completeness
    - tracking
    - mass-endomorphism
created_at: 2026-12-11T00:26:34Z
updated_at: 2026-12-14T23:46:58Z
parent: b9cj
---

Owner card 2026-12-11 (Q1, verbatim): "Yes (Recommended)": qbeta-toroidal-harmonics-basis becomes a conjecture with a tracking bean.

conj:qbeta-toroidal-harmonics-basis (folio/quantum-observable-universe/mass-endomorphism/qbeta-toroidal-harmonics-basis.ts) claims that the continuum limit of the multiblock Habiro knot trace on the trefoil is governed by toroidal harmonics of half-integer degree, that the parabolic-cylinder ODE is its Liouville-Green limit, and that the f-map order gap is the principal-mode projection. Its own sketch says none of the three steps is proved: step 1 infers the basis from the solid-torus support, step 2 asserts the projection, step 3 states c_4 = 2 and C = -22 without deriving them.

## Done when

Each step is proved (narrative proof + Lean) and the block returns to a proposition by owner card, or a step is refuted and the conjecture is narrowed or retired to fsh-guts with the owner's consent. Literature first (toroidal harmonics: Hobson; Liouville-Green: Olver).

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): scrapped as a duplicate. qou-0ctx tracks the same conjecture (conj:qbeta-toroidal-harmonics-basis) and is the bean the block's tracking note names; the work continues there.
