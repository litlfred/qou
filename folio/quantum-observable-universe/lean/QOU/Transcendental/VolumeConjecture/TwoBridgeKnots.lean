import QOU.Transcendental.VolumeConjecture.FigureEight
import QOU.Transcendental.VolumeConjecture.FiveTwo
import QOU.Transcendental.VolumeConjecture.Mirror

/-!
# The volume conjecture for `4₁` and `5₂`

* `volumeConjecture_figureEight_fiveTwo`: the link of every 2-bridge word is an explicit polygon in the 3-sphere, and the volume conjecture holds for every polygonal
  knot that is equivalent to the closed braid of `4₁` or of `5₂`, or to the mirror image of the latter. It holds for a link if and only if it holds for its mirror image.

Archimedean step: T3 `volumeConjecture_figureEight_fiveTwo`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.Core QOU.Core.OctahedralGluing QOU.Core.SimplexGluing QOU.Core.PolygonMoves QOU.BraidKnot QOU.HyperbolicVolume QOU.MathlibExt.PL QOU.LinkCarrier.KashaevJones
open QOU.MathlibExt.PL.GeomBraid BraidKnotOctonion.ClosedBraidPlane

/-- **The volume conjecture for `4₁`, for `5₂` and for mirror images**, with the polygon of a 2-bridge word. -/
theorem volumeConjecture_figureEight_fiveTwo :
    (∀ {n : ℕ} (w : Word n) {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ}, HalfTwists Ψ →
      ∃ h : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ₜ OnePoint (Fin 3 → ℝ),
        h '' w.drawnLink Ψ = (↑) '' ((fun X : Fin 3 → ℝ => (2 : ℝ) • X) ⁻¹' carrier ℝ w.edges)) ∧
    (∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) (hL' : 0 < (L.map refl₃).k),
      (∀ {R : Type} [CommRing R] (N : ℕ) [NeZero N] (r : Rˣ),
        colouredJonesR3 N r ⟨⟦L.map refl₃⟧, hL'⟩ = colouredJonesR3 N r⁻¹ ⟨⟦L⟧, hL⟩) ∧
      (∀ v, HasHyperbolicVolume (linkCompl (L.map refl₃)) v ↔ HasHyperbolicVolume (linkCompl L) v) ∧
      (VolumeConjectureFor (L.map refl₃) hL' ↔ VolumeConjectureFor L hL)) ∧
    (∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k), DeltaEquiv L (closureLink (figureEightWord.map ofLetter : BraidWord 3)) →
      HasHyperbolicVolume (linkCompl L) (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) ∧ VolumeConjectureFor L hL) ∧
    ∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : 0 < L.k), DeltaEquiv L (closureLink (fiveTwoWord.map ofLetter : BraidWord 3)) ∨
        DeltaEquiv (L.map refl₃) (closureLink (fiveTwoWord.map ofLetter : BraidWord 3)) →
      HasHyperbolicVolume (linkCompl L) QOU.Knot.FiveTwoVolume.VOL_5_2 ∧ VolumeConjectureFor L hL := by
  refine ⟨fun w _ hΨ => w.exists_link_polygon hΨ, fun L hL hL' => ?_, fun hL h => volumeConjectureFor_figureEight h hL, fun {L} hL h => ?_⟩
  · obtain ⟨V, -, C⟩ := volumeConjectureFor_mirror L hL hL'
    exact ⟨fun N _ r => colouredJonesR3_mirror N r hL hL', V, C⟩
  · rcases h with h | h
    · exact volumeConjectureFor_fiveTwo h hL
    · have hL' : 0 < (L.map refl₃).k := hL
      obtain ⟨V, -, C⟩ := volumeConjectureFor_mirror L hL hL'
      obtain ⟨v, c⟩ := volumeConjectureFor_fiveTwo h hL'
      exact ⟨(V _).1 v, C.1 c⟩

end QOU.VolumeConjecture
