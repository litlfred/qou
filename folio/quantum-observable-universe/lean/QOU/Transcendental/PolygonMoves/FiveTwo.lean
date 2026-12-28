import QOU.Core.TwoBridgeMoves.FiveTwo
import QOU.Core.TwoBridgeKnot
import QOU.Core.WordPolygon
import QOU.Transcendental.PolygonMoves.Agree
import QOU.Transcendental.PolygonMoves.ClosedBraid

/-!
# The 2-bridge drawing of the knot `5₂` is the closed braid `σ₀³ σ₁ σ₀⁻¹ σ₁`

* `fiveTwo_polygon`: a homeomorphism of space takes the polygon of the 2-bridge word of `5₂` onto the closed braid, multiplied by `4`.

**Why.** 135 moves of polygons, each checked with integers.

Archimedean step: T3 `fiveTwo_polygon`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open QOU.Core.OctahedralGluing BraidKnotOctonion.ClosedBraidPlane QOU.BraidKnot

/-- The word of the closed braid `σ₀³ σ₁ σ₀⁻¹ σ₁`. -/
abbrev fiveTwoWord : List (Fin 2 × Bool) := [(0, true), (0, true), (0, true), (1, true), (0, false), (1, true)]

/-- **The two drawings of the knot `5₂` are the same knot.** -/
theorem fiveTwo_polygon : ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
    e '' carrier ℝ Word.fiveTwo.edges = carrier ℝ (closureEdges (fiveTwoWord.map ofLetter : BraidWord 3) 2) :=
  exists_homeomorph_of_agree (c := 12) (p := FiveTwo.start) (q := FiveTwo.braidStart) (ms := FiveTwo.moves)
    (ns := FiveTwo.braidMoves) (A := FiveTwo.affine) (by decide +kernel)

end QOU.Core.PolygonMoves
