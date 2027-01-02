import QOU.BraidsAndKnots.ColouredJonesConnectedSum
import QOU.Transcendental.BorromeanComplement.BorromeanQuotient
import QOU.Transcendental.BraidKnotOctonion.BorromeanBraidVolume
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TilingIntegral.PlacedTetSubset
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree
import QOU.Transcendental.VolumeConjecture.LinkInvariance
import QOU.Transcendental.VolumeConjecture.OfFundamentalDomain

/-!
# The volume conjecture holds for the Borromean rings

The complement of the closed braid `(σ₀ σ₁⁻¹)³` in `S³` is the quotient of `ℍ³` by the Borromean group, and its hyperbolic volume is `8 G`. The growth rate of the
coloured Jones polynomials of the same closed braid is `8 G` too. So `VolumeConjectureFor` holds for every polygonal link that is equivalent to
this one, and it is not an empty statement.

Archimedean step: T3 `volumeConjectureFor_borromean`

-- Ref: [garoufalidis-le-2011] the volume conjecture for the Borromean rings.
-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.4.
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open Set QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter Topology
open QOU.Core.BorromeanComplement QOU.Archimedean.KnotComplementPoincare QOU.Archimedean.IdealPoincareGlobalStep
open HeckeTemperleyLieb.BorromeanBrunnianMarkovClosure QOU.LinkCarrier QOU.Knot.FigureEightVolume QOU.Archimedean.HyperbolicManifoldVolume _root_.MathlibExt.SphereChart QOU.Core.BorromeanGluing QOU.HyperbolicVolume.Neumann

attribute [local instance] mobiusAction

/-- **The volume conjecture for the Borromean rings**: every polygonal link that is equivalent to the closed braid `(σ₀ σ₁⁻¹)³` has a complement of the hyperbolic
volume `8 G`, and this is the growth rate of its coloured Jones polynomials. -/
theorem volumeConjectureFor_borromean {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L (closureLink braidWord)) (hL : 0 < L.k) :
    HasHyperbolicVolume (linkCompl L) (8 * ClausenFunctionMathlibFiller.Catalan_constant) ∧ VolumeConjectureFor L hL := by
  have h0 : 0 < (closureLink braidWord).k := closureLink_k_pos _
  obtain ⟨-, q, hq, orb, vol⟩ := borromean_quotient
  -- the complement in the one-point compactification and in the sphere
  let c := OnePoint.equivOfIsEmbeddingOfRangeEq pole chart isEmbedding_chart range_chart
  have hc : ∀ p : Fin 3 → ℝ, c p = chart p := fun _ => rfl
  let e : braidCompl ≃ₜ linkCompl (closureLink braidWord) := c.subtype fun y => by
    constructor
    · rintro hy ⟨x, hx, h⟩
      exact hy x hx (c.injective ((hc x).trans h)).symm
    · rintro hy x hx rfl
      exact hy ⟨x, hx, (hc x).symm⟩
  have hv : HasHyperbolicVolume (linkCompl (closureLink braidWord)) (8 * ClausenFunctionMathlibFiller.Catalan_constant) := by
    refine hasHyperbolicVolume_of_isFundamentalDomain (iUnion_subset fun _ => placedTet_subset _ _ _) borromeanTiling.isFundamentalDomain
      (fun γ p hp hγ => ?_) (e.isQuotientMap.comp hq) (fun x y => e.injective.eq_iff.trans (orb x y)) ?_ vol
    · refine Subtype.ext (placed_free DBor DBor_conditions ((bPairGroupOver GaussianInt.toComplex).symm.le γ.2) hp
        ((mobiusSMul_of_mem hp).symm.trans hγ))
    · exact mul_nonneg (by norm_num) QOU.Knot.Cl_2_pi_div_two_pos.le
  obtain ⟨-, h1, h2⟩ := volumeConjectureFor_iff h hL h0 hv
  have hb : (⟨⟦closureLink braidWord⟧, h0⟩ : linkTypes.carrier) =
      linkTypes.close ⟨2, (libraryEquiv 2).symm QOU.Mass.QuantumSl2.FigureEightClosure.borromeanBraid⟩ := by
    refine Subtype.ext ((braidLink_mk (m := 2) borromeanSignedWord).symm.trans ?_)
    have hw : (QuotientGroup.mk (FreeGroup.mk borromeanSignedWord) : Braid 2) =
        (libraryEquiv 2).symm QOU.Mass.QuantumSl2.FigureEightClosure.borromeanBraid := (libraryEquiv 2).injective (by
      rw [MulEquiv.apply_symm_apply]
      rfl)
    exact congrArg (braidLink 2) hw
  refine ⟨h1, h2.2 ((volume_conjecture_borromeanBraid).congr fun N => ?_)⟩
  unfold jonesGrowth
  rw [hb, colouredJonesR3_close, lib, MulEquiv.apply_symm_apply]

end QOU.VolumeConjecture
