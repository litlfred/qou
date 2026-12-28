import QOU.BraidsAndKnots.NeumannFrames.FrameFieldTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.IntegralHyp
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.PreimageSmul

/-!
# The translate of a fundamental domain

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 setIntegral_translate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The translate of a fundamental domain** is a fundamental domain for the conjugate group, and the integral of the translate of a density is
the same. -/
theorem setIntegral_translate {κ : (Fin 3 → ℝ) → ℂ} {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) (hF : IsFundamentalDomain Γ D hypVolume)
    (hi : IntegrableOn κ D) (g : SL2C) : IsFundamentalDomain (conjGroup g Γ) ((fun p => g⁻¹ • p) ⁻¹' D) hypVolume ∧
      IntegrableOn (fun p => κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3) ((fun p => g⁻¹ • p) ⁻¹' D) ∧
      ∫ p in (fun p => g⁻¹ • p) ⁻¹' D, κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3 = ∫ p in D, κ p := by
  have hm : ∀ k : SL2C, Measurable fun p : Fin 3 → ℝ => k • p := fun k =>
    measurable_const_smul (⟨k, Subgroup.mem_zpowers k⟩ : Subgroup.zpowers k)
  let e : (Fin 3 → ℝ) ≃ᵐ (Fin 3 → ℝ) := ⟨⟨fun p => g⁻¹ • p, fun p => g • p, smul_inv_smul g, inv_smul_smul g⟩, hm _, hm _⟩
  have he : MeasurePreserving e hypVolume hypVolume := ⟨hm _, Measure.ext fun A hA => by
    exact (Measure.map_apply (hm _) hA).trans (hypVolume_preimage_smul g⁻¹ hA)⟩
  have hD' : (fun p => g⁻¹ • p) ⁻¹' D ⊆ upperHalfSpace := fun p hp => smul_mem_upper.1 (hD hp)
  have hF' : (fun p : Fin 3 → ℝ => κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3 * (p 2 : ℂ) ^ 3) =
      (fun p => κ p * (p 2 : ℂ) ^ 3) ∘ e := funext fun p => by
    show _ = κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3
    by_cases h0 : p 2 = 0
    · have : g⁻¹ • p = p := mobiusSMul_of_not_mem fun h : 0 < p 2 => h.ne' h0
      simp [this, h0]
    · exact div_mul_cancel₀ _ (pow_ne_zero 3 (by exact_mod_cast h0))
  obtain ⟨a1, a2⟩ := setIntegral_hypVolume κ hD
  obtain ⟨b1, b2⟩ := setIntegral_hypVolume (fun p => κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3) hD'
  refine ⟨?_, ?_, ?_⟩
  · refine hF.preimage_of_equiv he.quasiMeasurePreserving ((MulAut.conj g).subgroupMap Γ).bijective fun γ p => ?_
    show g⁻¹ • (g * (γ : SL2C) * g⁻¹) • p = (γ : SL2C) • g⁻¹ • p
    rw [← mul_smul, ← mul_smul]; congr 1; group
  · rw [b2, hF']
    exact (he.integrableOn_comp_preimage e.measurableEmbedding).2 (a2.1 hi)
  · rw [b1, hF', a1, ← he.setIntegral_preimage_emb e.measurableEmbedding _ D]
    rfl

end QOU.HyperbolicVolume.Neumann
