import QOU.BraidsAndKnots.NeumannFrames.Transl
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.VolCoordPt
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# A fundamental domain in the two models of hyperbolic space

A fundamental domain in the upper half space gives a fundamental domain of the same volume in the model `H3`.

Archimedean step: T3 isFundamentalDomain_coordPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

set_option synthInstance.maxHeartbeats 100000 in
/-- **A fundamental domain in coordinates is a fundamental domain in `H3`** with the same volume. -/
theorem isFundamentalDomain_coordPt {Γ : Subgroup SL2C} {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume)
    [MulAction Γ H3] (hact : ∀ (γ : Γ) (y : H3), γ • coordPt y = coordPt (γ • y)) :
    IsFundamentalDomain Γ (coordPt ⁻¹' D) H3.vol ∧ H3.vol (coordPt ⁻¹' D) = hypVolume D := by
  obtain ⟨hemb, hmap⟩ := map_coordPt_vol
  have hle : Measure.map coordPt H3.vol ≤ hypVolume := hmap ▸ Measure.restrict_le_self
  have hsm : ∀ γ : Γ, γ • (coordPt ⁻¹' D) = coordPt ⁻¹' (γ • D) := fun γ => by
    ext y
    rw [mem_smul_set_iff_inv_smul_mem, mem_preimage, mem_preimage, mem_smul_set_iff_inv_smul_mem, hact]
  refine ⟨⟨?_, ?_, fun γ δ hγδ => ?_⟩, ?_⟩
  · exact (h.nullMeasurableSet.mono hle).preimage ⟨hemb.measurable, Measure.AbsolutelyContinuous.rfl⟩
  · have h1 : ∀ᵐ p ∂(Measure.map coordPt H3.vol), ∃ g : Γ, g • p ∈ D := h.ae_covers.filter_mono (ae_mono hle)
    filter_upwards [hemb.ae_map_iff.1 h1] with y hy
    exact hy.imp fun g hg => by rwa [mem_preimage, ← hact]
  · have h1 : hypVolume (γ • D ∩ δ • D) = 0 := h.aedisjoint hγδ
    show H3.vol (γ • (coordPt ⁻¹' D) ∩ δ • (coordPt ⁻¹' D)) = 0
    rw [hsm, hsm, ← preimage_inter, ← hemb.map_apply]
    exact le_antisymm ((hle _).trans h1.le) (zero_le _)
  · rw [← hemb.map_apply, hmap, Measure.restrict_apply₀' measurableSet_upperHalfSpace.nullMeasurableSet, inter_eq_left.2 hDU]

end QOU.HyperbolicVolume.Neumann
