---
# qou-sdx1
title: '5_2 saddle-offset zero: exact form, not the quadratic truncation root'
status: todo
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
