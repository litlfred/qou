import QOU.BraidsAndKnots.ColouredJonesConnectedSum
import QOU.Transcendental.BraidKnotOctonion.FigureEightBraidVolume
import QOU.Transcendental.FigureEightComplement.HyperbolicStructure
import QOU.Transcendental.PolygonMoves.FigureEight
import QOU.Transcendental.VolumeConjecture.LinkInvariance
import QOU.Transcendental.VolumeConjecture.OfPlacedGluing
import QOU.Transcendental.VolumeConjecture.TwoBridgeLink

/-!
# The volume conjecture holds for the figure-eight knot

The complement of the closed braid `(σ₀ σ₁⁻¹)²` in `S³` is homeomorphic to the complement of the standard diagram of `4₁`, which is the quotient of `ℍ³` by Riley's
group. Its hyperbolic volume is `2 Cl₂(π/3)`, and this is the growth rate of the coloured Jones polynomials of the same closed braid. So `VolumeConjectureFor` holds
for every polygonal knot that is equivalent to it.

Archimedean step: T3 `volumeConjectureFor_figureEight`

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Chapter 3.
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.BraidKnot QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter Topology QOU.LinkCarrier
open QOU.Archimedean.KnotComplementPoincare QOU.Core.PolygonMoves BraidKnotOctonion.ClosedBraidPlane QOU.Core.SimplexGluing
open QOU.Knot.FigureEightVolume QOU.Mass.QuantumSl2.FigureEightClosure QOU.Core.RileyIdealTriangulations

/-- **The volume conjecture for the figure-eight knot**: every polygonal knot that is equivalent to the closed braid `(σ₀ σ₁⁻¹)²` has a complement of the hyperbolic
volume `2 Cl₂(π/3)`, and this is the growth rate of its coloured Jones polynomials. -/
theorem volumeConjectureFor_figureEight {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L (closureLink (figureEightWord.map ofLetter : BraidWord 3)))
    (hL : 0 < L.k) :
    HasHyperbolicVolume (linkCompl L) (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) ∧ VolumeConjectureFor L hL := by
  have h0 : 0 < (closureLink (figureEightWord.map ofLetter : BraidWord 3)).k := closureLink_k_pos _
  obtain ⟨Ψ, hΨ⟩ := exists_half_twists
  obtain ⟨s, -, q, hq, orb, vol⟩ := QOU.Core.FigureEightComplement.figureEight_complement hΨ
  obtain ⟨e⟩ := exists_homeomorph_linkCompl _ hΨ _ two_ne_zero figureEight_polygon s
  have hv : HasHyperbolicVolume (linkCompl (closureLink (figureEightWord.map ofLetter : BraidWord 3))) (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) :=
    hasHyperbolicVolume_of_placed D41 D41_conditions (QOU.Core.RileyPoincareWords.pairGroup₄₁ QOU.Archimedean.KnotComplementVolume.omega_sq_add) (e.isQuotientMap.comp hq)
      (fun x y => e.injective.eq_iff.trans (orb x y)) (mul_pos two_pos QOU.Knot.Cl_2_pi_div_three_pos).le vol
  obtain ⟨-, h1, h2⟩ := volumeConjectureFor_iff h hL h0 hv
  have hb : (⟨⟦closureLink (figureEightWord.map ofLetter : BraidWord 3)⟧, h0⟩ : linkTypes.carrier) =
      linkTypes.close ⟨2, (libraryEquiv 2).symm figureEightBraid⟩ := by
    refine Subtype.ext ((braidLink_mk (m := 2) figureEightWord).symm.trans ?_)
    have hw : (QuotientGroup.mk (FreeGroup.mk figureEightWord) : Braid 2) = (libraryEquiv 2).symm figureEightBraid := (libraryEquiv 2).injective (by
      rw [MulEquiv.apply_symm_apply]
      rfl)
    exact congrArg (braidLink 2) hw
  refine ⟨h1, h2.2 (volume_conjecture_figureEightBraid.congr fun N => ?_)⟩
  unfold jonesGrowth
  rw [hb, colouredJonesR3_close, lib, MulEquiv.apply_symm_apply]

end QOU.VolumeConjecture
