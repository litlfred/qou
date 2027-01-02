import QOU.BraidsAndKnots.ColouredJonesConnectedSum
import QOU.Transcendental.BraidKnotOctonion.FiveTwoBraidVolume
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.FiveTwoComplement
import QOU.Transcendental.PolygonMoves.FiveTwo
import QOU.Transcendental.VolumeConjecture.LinkInvariance
import QOU.Transcendental.VolumeConjecture.OfPlacedGluing
import QOU.Transcendental.VolumeConjecture.TwoBridgeLink

/-!
# The volume conjecture holds for the knot `5₂`

The complement of the closed braid `σ₀³ σ₁ σ₀⁻¹ σ₁` in `S³` is homeomorphic to the complement of the standard diagram of `5₂`, which is the quotient of `ℍ³` by
Riley's group. Its hyperbolic volume is `VOL_5_2`, and this is the growth rate of the coloured Jones polynomials of the same closed braid. So `VolumeConjectureFor`
holds for every polygonal knot that is equivalent to it.

Archimedean step: T3 `volumeConjectureFor_fiveTwo`
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.BraidKnot QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter Topology QOU.LinkCarrier
open QOU.Archimedean.KnotComplementPoincare QOU.Core.PolygonMoves BraidKnotOctonion.ClosedBraidPlane QOU.Core.SimplexGluing
open QOU.Knot.FigureEightVolume QOU.Mass.QuantumSl2.FigureEightClosure QOU.BraidKnot.AJFiveTwo QOU.Knot.FiveTwoVolume

/-- **The volume conjecture for the knot `5₂`**: every polygonal knot that is equivalent to the closed braid `σ₀³ σ₁ σ₀⁻¹ σ₁` has a complement of the hyperbolic
volume `VOL_5_2`, and this is the growth rate of its coloured Jones polynomials. -/
theorem volumeConjectureFor_fiveTwo {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L (closureLink (fiveTwoWord.map ofLetter : BraidWord 3)))
    (hL : 0 < L.k) : HasHyperbolicVolume (linkCompl L) VOL_5_2 ∧ VolumeConjectureFor L hL := by
  have h0 : 0 < (closureLink (fiveTwoWord.map ofLetter : BraidWord 3)).k := closureLink_k_pos _
  obtain ⟨Ψ, hΨ⟩ := exists_half_twists
  obtain ⟨s, -, q, hq, orb, vol⟩ := QOU.Core.FiveTwoComplement.fiveTwo_complement hΨ
  obtain ⟨e⟩ := exists_homeomorph_linkCompl _ hΨ _ two_ne_zero fiveTwo_polygon s
  have hv : HasHyperbolicVolume (linkCompl (closureLink (fiveTwoWord.map ofLetter : BraidWord 3))) VOL_5_2 :=
    hasHyperbolicVolume_of_placed D52 D52_conditions (QOU.Core.RileyPoincareWords.pairGroup₅₂ hu₀) (e.isQuotientMap.comp hq)
      (fun x y => e.injective.eq_iff.trans (orb x y)) (mul_pos three_pos (QOU.Archimedean.BlochWignerPositive.blochWigner_lob_pos fiveTwoShape_im_pos)).le vol
  obtain ⟨-, h1, h2⟩ := volumeConjectureFor_iff h hL h0 hv
  have hb : (⟨⟦closureLink (fiveTwoWord.map ofLetter : BraidWord 3)⟧, h0⟩ : linkTypes.carrier) =
      linkTypes.close ⟨2, (libraryEquiv 2).symm fiveTwoBraid⟩ := by
    refine Subtype.ext ((braidLink_mk (m := 2) fiveTwoWord).symm.trans ?_)
    have hw : (QuotientGroup.mk (FreeGroup.mk fiveTwoWord) : Braid 2) = (libraryEquiv 2).symm fiveTwoBraid := (libraryEquiv 2).injective (by
      rw [MulEquiv.apply_symm_apply]
      rfl)
    exact congrArg (braidLink 2) hw
  refine ⟨h1, h2.2 (volume_conjecture_fiveTwoBraid.2.congr fun N => ?_)⟩
  unfold jonesGrowth
  rw [hb, colouredJonesR3_close, lib, MulEquiv.apply_symm_apply]

end QOU.VolumeConjecture
