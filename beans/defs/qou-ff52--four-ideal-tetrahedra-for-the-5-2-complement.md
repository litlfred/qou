---
# qou-ff52
$schema: bean/1.0.0
title: "Four ideal tetrahedra for the 5_2 complement: tiling of H^3 under Riley's group"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T07:22:34Z
updated_at: 2026-12-27T07:22:34Z
parent: qou-5vkl
targets:
    - 'prop:pre-archimedean-five-two-bloch-class'
    - 'prop:five-two-volume-constant'
---

The remark of `prop:pre-archimedean-five-two-bloch-class` cites Thurston for the triangulation of the 5₂ complement by four ideal tetrahedra of shapes θ, ε, ε, θ. Issue #20490.

Found by one 2–3 move from the three-tetrahedron gluing `ftGluing`; its edge equations are exactly the two rows of item 3 on that page. Related: qou-yvyd (layered triangulation from the Farey word; its fold is a search result. This item doesn't claim that the two gluings are the same).

Lean: `QOU/Core/FiveTwoFourTetrahedra.lean`, `QOU/Transcendental/MassTheory/FiveTwoFourTetrahedra/{ShapePos,AngleSums,Conditions,Tiling}.lean`; main statement `four_tetrahedra_tile`.

## Done when

- Lean without `sorry`; page and remark changed.
- An agent other than the author reads the statement and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Issue #20490. Proved in Lean, page written, on ref e235f021d1 (patch: project files, round5/four-tetrahedra/ff52.patch). Waits for the second reader.

**Second reading, 2026-12-27, thread "Prove cited formal-group results in Lean": signed. No error in the statement or the proof; one sentence of a remark needs a change.**

Read: both new pages, the changed remarks, all five Lean files. The Lean files were not recompiled by the reader. Recomputed with a separate program, 60 digits, at the root u with Im u < 0:

- Table: the four common faces and the four matrices pair all 16 faces, each vertex goes where the table says, and the partners are those of `ffGluing`. `ffV` and the words of `ffWord` read against the page by eye: same.
- Edge classes built from the page's table alone: lengths 6, 7, 8, 3, with the parameters the proof page lists. Products 1, angle sums 2π, holonomy +1 in SL₂ for all four classes.
- Shapes θ, ε, ε, θ; θ³ - θ + 1 = 0, ε = θ² - 1, θ = 1 - 1/y.
- Angle argument, class of seven: arg θ + arg(1 - 1/θ) < π and arg θ < π give less than 2π, and the last angle is below π, so 3π is excluded and the sum of the four is π. Correct, and the same as in `ff_angle_sums`.
- Cusps: λ²ψ(image) = ψ(vertex) holds for all 48 pairs of a face and a vertex. The conclusion (closed path gives ±1, so the matrix is parabolic or trivial up to sign) is right.
- g₃⁻¹g₄ = X and g₁g₄X⁻² = Y. The three tetrahedra after the Pachner move, (∞,b,c,e), (d,b,c,e), (∞,a,b,c), all have the shape y up to relabelling.
- The second row, squared, is the second row of item 3 on the page of the pre-Archimedean class.
- The new pages do not claim that ℍ³/Γ is the knot complement; the remark cites it.

Please change:

1. Remark on the page of the pre-Archimedean class: "[three of shape y](prop:five-two-volume-constant) both triangulate ℍ³/Γ; this is proved there". The proposition linked for the three tetrahedra does not state the tiling, and its Lean theorem `five_two_volume_constant` does not contain it. It is only in the closing paragraph of that page, which still cites Ratcliffe for Poincaré's theorem. Either say that the four are proved there and the three are discussed in the closing paragraph, or update that paragraph (Poincaré's theorem is now the instance `idealPoincarePolyhedron`, and `D52_conditions` gives the tiling). The remark at the end of the new proof page rests on the same link.

Optional:

2. The header of `QOU/Core/FiveTwoFourTetrahedra.lean` says "for the complement of 5₂" and "an ideal triangulation of the 5₂ complement". Better "of ℍ³ modulo Riley's group of 5₂", as on the page.
3. `four_tetrahedra_tile` has `F : Type`; `edge_equations` holds in every universe. A universe variable would match "a commutative ring".

2026-12-27: approved by the owner on a card; PR https://github.com/litlfred/qou/pull/20511 opened.

- 2026-12-27: merged to main as #20511.
