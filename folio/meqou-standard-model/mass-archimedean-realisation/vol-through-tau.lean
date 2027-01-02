-- Ref: [kashaev1997] Kashaev, The hyperbolic volume of knots from the quantum dilogarithm.
-- Ref: [murakami-murakami2001] Murakami-Murakami, The colored Jones polynomials and
--   the simplicial volume of a knot.
-- Vol(K) factors through the QOU fibre functor τ : C → Arch.
--
-- The hypotheses are the volume conjecture for the one link (`VolumeConjectureFor`) and the
-- computation rule (C): the archimedean realization of the algebraic quantum volume is the limit
-- of the growth rates of the coloured Jones polynomials. Both sides of the conjecture are defined.
--
-- The categorified `VolThroughTau` data packaging (with `Category C`)
-- lives in lean/QOU/BringsSurface/MotivesArchimedean.lean.
import QOU.BringsSurface.MotivesArchimedean
import QOU.Transcendental.VolumeConjecture.WellPosed

namespace QOU.BraidsKnots

open Filter QOU.HyperbolicVolume QOU.LinkCarrier QOU.VolumeConjecture QOU.Core.BorromeanComplement
open QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid

attribute [instance] ArchimedeanCategory.cat

/-- **`Vol(K)` factors through `τ`, for a link `K` that is the closure of the braid `b`.**

1. Suppose that the complement of `K` has the hyperbolic volume `v`, that the volume conjecture holds for `K`, and that `τ_arch`
   evaluates `Vol_q(b)` as the growth rate of the coloured Jones polynomials of the closure of `b` (the computation rule (C)).
   Then `v = τ_arch (Vol_q(b))`.
2. For the Borromean rings, the closure of `(σ₀ σ₁⁻¹)³`, the rule (C) alone gives `τ_arch (Vol_q(b)) = 8 G`. -/
theorem vol_through_tau_of_volumeConjecture {C : Type*} [CategoryTheory.Category C] {Arch : ArchimedeanCategory}
    (τ : FibreFunctor C Arch) (b : AnyBraid) (algVol : C)
    (hC : Tendsto (jonesGrowth (linkTypes.close b)) atTop (nhds (τ.archRestriction algVol)))
    {K : PolygonalLink ℝ (Fin 3 → ℝ)} (hK : 0 < K.k) (hb : linkTypes.close b = ⟨⟦K⟧, hK⟩) :
    (∀ v : ℝ, HasHyperbolicVolume (linkCompl K) v → VolumeConjectureFor K hK → v = τ.archRestriction algVol) ∧
    (DeltaEquiv K (closureLink braidWord) → τ.archRestriction algVol = 8 * ClausenFunctionMathlibFiller.Catalan_constant) := by
  have key : ∀ v : ℝ, HasHyperbolicVolume (linkCompl K) v → VolumeConjectureFor K hK → v = τ.archRestriction algVol :=
    fun v hv H => tendsto_nhds_unique (H v hv) (hb ▸ hC)
  refine ⟨key, fun h => ?_⟩
  obtain ⟨h1, h2⟩ := volume_conjecture_wellPosed.2.2 K hK h
  exact (key _ h1 h2).symm

end QOU.BraidsKnots
