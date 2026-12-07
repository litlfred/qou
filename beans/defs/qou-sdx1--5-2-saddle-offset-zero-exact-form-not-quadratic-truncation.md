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

2026-12-07 (scoping, thread "Put the 5_2 and lepton saddles in exact form"): no Lean definition of the 5_2 towers exists yet (only coefficient matrices in Nuclear/FiveTwoStokesMatrixIdentities). Route that avoids the order-18 polynomial and the growth bound entirely: define o(q) = c+(q) - c-(q) analytically on [0, 1/2] (q-Pochhammer, E_l^(n)(q) = sum_s s^(l-1) q^(s(n+1))/(1-q^s), towers H+-_(k,m) (GGM 89/90), c-slots 1/6 - 4E2hat and 1/12 - 2E2hat, sandwich (95a/b)), prove continuity (M-test), and prove o(cutLo) > 0, o(cutHi) < 0 by rational enclosures (partial sums plus geometric tail bounds; tower terms decay like q^(n^2), E2hat needs ~12 terms at q = 0.0893). Then IVT gives the zero in the cut with no named hypothesis. Estimated size: ~1000 Lean lines, multi-session. Literature: GGM arXiv 2007.10190 and 2012.00062 give the towers; no closed form for c+ - c- is known.
