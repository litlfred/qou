import QOU.Core.TwoBridgeMoves.FigureEight
import QOU.Core.WordPolygon
import QOU.Transcendental.PolygonMoves.Agree
import QOU.Transcendental.PolygonMoves.ClosedBraid

/-!
# The 2-bridge drawing of the figure-eight knot is the closed braid `(σ₀ σ₁⁻¹)²`

* `figureEight_polygon`: a homeomorphism of space takes the polygon of the 2-bridge word of `4₁` onto the closed braid, multiplied by `4`.

**Why.** 107 moves of polygons, each checked with integers.

Archimedean step: T3 `figureEight_polygon`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open QOU.Core.OctahedralGluing BraidKnotOctonion.ClosedBraidPlane QOU.BraidKnot

/-- The word of the closed braid `(σ₀ σ₁⁻¹)²`. -/
abbrev figureEightWord : List (Fin 2 × Bool) := [(0, true), (1, false), (0, true), (1, false)]

/-- **The two drawings of the figure-eight knot are the same knot.** -/
theorem figureEight_polygon : ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
    e '' carrier ℝ Word.figureEight.edges = carrier ℝ (closureEdges (figureEightWord.map ofLetter : BraidWord 3) 2) :=
  exists_homeomorph_of_agree (c := 12) (p := FigureEight.start) (q := FigureEight.braidStart) (ms := FigureEight.moves)
    (ns := FigureEight.braidMoves) (A := FigureEight.affine) (by decide +kernel)

end QOU.Core.PolygonMoves
