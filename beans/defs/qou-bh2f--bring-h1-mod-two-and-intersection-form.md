---
# qou-bh2f
$schema: bean/1.0.0
title: 'Lean: H¹ of Bring''s {5,4} map over a ring with 2 = 0, and its cup form, is the theta model V₄ × V₄'
status: in-progress
type: task
priority: normal
tags:
    - lean-formalisation
    - homology
parent: qou-brw5
created_at: 2026-12-23T13:40:00Z
updated_at: 2026-12-23T13:40:00Z
---

The theta-characteristic results (Braden–Disney-Hogg 5.6, 5.7, 5.9; `BraidKnotOctonion/BringThetaCharacteristicsSymplectic.lean`) are proved on the model H8 = V₄ × V₄ with ω and Φ; the missing step is "the module is the first homology of the curve". Main has H¹ of the map over rings with 30 a unit (`QOU/BringsSurface/BringH1Standard.lean`), which excludes 𝔽₂.

Computed 2026-12-23 (scripts in /mnt/project-files/bring-homology/): over 𝔽₂ the cellular H₁ of the map (24 pentagons, 60 edges, 30 vertices, rotation group S₅) has dimension 8 and is V₀ ⊕ V₀ as an 𝔽₂S₅-module (End has dimension 4). S₅ alone leaves a 3-dimensional space of invariant alternating forms, so the form must come from the surface: the cup product on the barycentric subdivision (114 vertices, 360 edges, 240 triangles) is nondegenerate, S₅-invariant, and gives theta orbits even [1,5,5,5,10,10,10,30,30,30], odd [20,20,20,60], the paper's. All 6 equivariant isomorphisms H¹ → H8 carry the cup form to ω.

Split with the lane 1 thread (qou-gu23): that thread does compact Riemann surface ≅ map (triangulation, cellular = singular homology).

## Done when

1. Lean, over any commutative ring with (2 : R) = 0, reusing BringH1Standard's C0/C1/C2/H1 and h1Rep: an S₅-equivariant isomorphism H¹ ≅ V₄ × V₄ (Φ).
2. Lean: the cup form on the subdivision, transported to H¹, is ω.
3. The `Cited result:` lines of 5.7 and 5.9 then say only: missing the map ≅ curve and quadratic refinements ↔ theta characteristics.
