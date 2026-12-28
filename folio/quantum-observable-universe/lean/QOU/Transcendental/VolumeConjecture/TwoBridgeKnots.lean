import QOU.Transcendental.VolumeConjecture.FigureEight
import QOU.Transcendental.VolumeConjecture.FiveTwo

/-!
# The volume conjecture for `4₁` and `5₂`

* `volumeConjecture_figureEight_fiveTwo`: the link of every 2-bridge word is an explicit polygon in the 3-sphere, and the volume conjecture holds for every polygonal
  knot that is equivalent to the closed braid of `4₁` or of `5₂`.

Archimedean step: T3 `volumeConjecture_figureEight_fiveTwo`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.Core QOU.Core.OctahedralGluing QOU.Core.SimplexGluing QOU.Core.PolygonMoves QOU.BraidKnot QOU.HyperbolicVolume QOU.MathlibExt.PL
open QOU.MathlibExt.PL.GeomBraid BraidKnotOctonion.ClosedBraidPlane

/-- **The volume conjecture for `4₁` and `5₂`**, with the polygon of a 2-bridge word. -/
theorem volumeConjecture_figureEight_fiveTwo :
    (∀ {n : ℕ} (w : Word n) {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ}, HalfTwists Ψ →
      ∃ h : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ₜ OnePoint (Fin 3 → ℝ),
        h '' w.drawnLink Ψ = (↑) '' ((fun X : Fin 3 → ℝ => (2 : ℝ) • X) ⁻¹' carrier ℝ w.edges)) ∧
    (∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k), DeltaEquiv L (closureLink (figureEightWord.map ofLetter : BraidWord 3)) →
      HasHyperbolicVolume (linkCompl L) (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) ∧ VolumeConjectureFor L hL) ∧
    ∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k), DeltaEquiv L (closureLink (fiveTwoWord.map ofLetter : BraidWord 3)) →
      HasHyperbolicVolume (linkCompl L) QOU.Knot.FiveTwoVolume.VOL_5_2 ∧ VolumeConjectureFor L hL :=
  ⟨fun w _ hΨ => w.exists_link_polygon hΨ, fun hL h => volumeConjectureFor_figureEight h hL, fun hL h => volumeConjectureFor_fiveTwo h hL⟩

end QOU.VolumeConjecture
