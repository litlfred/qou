---
# qou-sdx1
title: '5_2 saddle-offset zero: exact form, not the quadratic truncation root'
status: in-progress
type: task
priority: high
tags:
    - saddle-exactness
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

The zero of the 5_2 Stokes offset o(q) is given only as q ≈ 0.0875 = (−9+√193)/56, root of the quadratic truncation 1 − 9q − 28q² (PlancherelNormalisationAndScaleBounds.saddleQuadPoly, bean qou-hgm6). The zero of the full series has no exact form; SaddleOffsetBarGrade relies on the numerical probe saddle_offset_zero_location_probe.py. Related gap qou-q86o. Goal: an exact characterisation of the zero (closed form, algebraic equation in q, or a proof that none exists and the right object is a cut), then drain the hits.

2026-12-04 (PR 11456): o(q) computed exactly to order 55 (integer coefficients, no product/rational structure). Zero located as the rational cut (893108/10⁷, 893109/10⁷): QOU/MassTheory/SaddleOffsetZeroCut.lean proves the order-18 sign change over Q and that (−9+√193)/56 lies below the cut (so the old quadratic root is NOT the zero, ~2% low; true zero ≈ 0.0893108158). QOU/Transcendental/MassTheory/SaddleOffsetZeroCut.lean: IVT from the named tail hypothesis OffsetTailWithin. Remaining: prove the growth bound |o_k| ≤ 50·(3/2)^k (observed through k = 55) to discharge OffsetTailWithin.
