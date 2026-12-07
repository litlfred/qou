import QOU.Transcendental.MassTheory.IdealTetFromVertices.MemIdealTetrahedron

/-
# File A2 — the ideal tetrahedron as an intersection of geodesic half-spaces,
#           built FROM its four ideal vertices.

Given a far vertex `∞` and three finite boundary vertices `P₁, P₂, P₃ ∈ ∂H³` on the
unit circle (Milnor's normalized position), the ideal tetrahedron is the
intersection of its four geodesic half-spaces, each oriented toward the interior:

* the face `{∞, P₂, P₃}` opposite `P₁` — the vertical half-space
  `verticalHalfSpaceThrough P₂ P₃ P₁` (toward `P₁`);
* the face `{∞, P₁, P₃}` opposite `P₂` — `verticalHalfSpaceThrough P₁ P₃ P₂`;
* the face `{∞, P₁, P₂}` opposite `P₃` — `verticalHalfSpaceThrough P₁ P₂ P₃`;
* the face `{P₁, P₂, P₃}` opposite `∞` — the **exterior of the unit hemisphere**
  (`hemisphereExterior 1`), the side of `geodesicPlaneThrough P₁ P₂ P₃ = hemisphere 1`
  that contains `∞` (points high above the cap).

**Every face is built from the vertices.**  The three vertical faces are the File-A1
`verticalHalfSpaceThrough` of pairs of vertices oriented by the opposite vertex; the
hemisphere face is the unit hemisphere, which is the geodesic plane through the three
finite vertices precisely because they lie on the unit circle
(`vertices_on_unit_hemisphere`).  Nothing here mentions `chordHalfplane` or
`inscribedTriangle` — those are DERIVED downstream (File A3), never assumed.

The geometric engine is `sarea_circlePoint_unit`: the signed area of a chord of the
unit circle against any point is `2 sin ψ · (cos ψ − w·nθ)` — the exact quantity a
`chordHalfplane` tests.  File A3 turns this into the region identity
`idealTetrahedron = chimney`.

Archimedean (ℝ): `sin`, `cos`, `Real.sqrt`, ordering — §7c.

  -- Ref: [milnor1982] Appendix ; [thurston1978] Ch. 7 ; [ratcliffe] §4.6–4.7
  -- Ref: [leitner2026] beans qou-idvt (T2), qou-473l (T2 vertex-independence)

The earlier steps of this file are a chain of modules under `IdealTetFromVertices/`, one
archimedean step each (issue #12834).

Archimedean step: T1 vertices_on_unit_hemisphere
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real
open QOU.Archimedean.HyperbolicVolume

/-- **The three finite vertices lie on the unit hemisphere's boundary circle** — the
justification that `hemisphere 1` is `geodesicPlaneThrough P₁ P₂ P₃` for the
normalized position (the vertices' circumcircle IS the unit circle).  Together with
the cited totally-geodesic classification (File A1), this is why the hemisphere face
of the tetrahedron is the unit hemisphere. -/
theorem vertices_on_unit_hemisphere (a : ℝ) :
    (circlePoint 1 a).1 ^ 2 + (circlePoint 1 a).2 ^ 2 = 1 := by
  simp only [circlePoint, one_mul]
  exact Real.cos_sq_add_sin_sq a

end QOU.Archimedean
