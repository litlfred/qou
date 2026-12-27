import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.FrameFieldTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.IntegralHyp
import QOU.Transcendental.HyperbolicVolume.Neumann.DensitySmul
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.PreimageSmul

/-!
# The complex volume for a conjugate group

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 IsComplexVolume.translate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem FrameField.IsDensity.translate {S : FrameField Γ} {κ : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) (g : SL2C) :
    (S.translate g).IsDensity fun p => κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3 := by
  intro p hp U β hU hpU hβ hs
  have hq : g⁻¹ • p ∈ upperHalfSpace \ S.link := ⟨smul_mem_upper.2 hp.1, hp.2⟩
  have hm : g⁻¹ • p ∈ translateSet g⁻¹ U := ⟨hq.1, by rw [mem_preimage, inv_inv, smul_inv_smul]; exact hpU⟩
  have hV := isOpen_translateSet g⁻¹ hU
  have h := hκ (g⁻¹ • p) hq _ _ hV hm (hβ.translate g⁻¹) fun q hq => by
    have := (hs _ hq.2).mul_left g⁻¹
    have e : (S.translate g).s (g⁻¹⁻¹ • q) = g * S.s q := by
      show g * S.s (g⁻¹ • g⁻¹⁻¹ • q) = _
      rw [inv_inv, inv_smul_smul]
    rwa [e, inv_mul_cancel_left] at this
  obtain ⟨L, hL, hdet⟩ := hasFDerivAt_poincareExt g⁻¹ p hp.1
  have hφ : HasFDerivAt (fun q => g⁻¹ • q) L p := hL.congr_of_eventuallyEq (by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp.1] with q hq using mobiusSMul_of_mem hq)
  have h' := density_of_comp (β := β) (β' := fun q => g⁻¹ * β (g⁻¹⁻¹ • q)) g⁻¹ hφ
    (fun i j => ((hβ.translate g⁻¹ i j).contDiffAt (hV.mem_nhds hm)).differentiableAt (by simp))
    (fun i j => ((hβ i j).contDiffAt (hU.mem_nhds hpU)).differentiableAt (by simp)) (.of_forall fun q => by
      show g⁻¹ * β (g⁻¹⁻¹ • g⁻¹ • q) = _
      rw [inv_inv, smul_inv_smul])
  have hdet' : (L.det : ℂ) * (p 2 : ℂ) ^ 3 = ((g⁻¹ • p) 2 : ℂ) ^ 3 := by
    have : (g⁻¹ • p) 2 = _ := congrFun (mobiusSMul_of_mem (g := g⁻¹) hp.1) 2
    rw [this]; exact_mod_cast hdet
  have h0 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast (show 0 < p 2 from hp.1).ne'
  show κ (g⁻¹ • p) * ((g⁻¹ • p) 2 : ℂ) ^ 3 / (p 2 : ℂ) ^ 3 = _
  rw [h', ← h, ← hdet']
  field_simp

/-- **The complex volume is the same for a conjugate group.** It holds for every subgroup of `SL(2, ℂ)`. -/
theorem IsComplexVolume.translate {V : ℂ} (h : IsComplexVolume Γ V) (g : SL2C) : IsComplexVolume (conjGroup g Γ) V := by
  obtain ⟨S, κ, D, hκ, hD, hF, hi, rfl⟩ := h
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
  refine ⟨S.translate g, _, _, hκ.translate g, hD', ?_, ?_, ?_⟩
  · refine hF.preimage_of_equiv he.quasiMeasurePreserving ((MulAut.conj g).subgroupMap Γ).bijective fun γ p => ?_
    show g⁻¹ • (g * (γ : SL2C) * g⁻¹) • p = (γ : SL2C) • g⁻¹ • p
    rw [← mul_smul, ← mul_smul]; congr 1; group
  · rw [b2, hF']
    exact (he.integrableOn_comp_preimage e.measurableEmbedding).2 (a2.1 hi)
  · rw [b1, hF', a1, ← he.setIntegral_preimage_emb e.measurableEmbedding _ D]
    congr 2
    exact Finset.sum_congr rfl fun j _ => ((S.curve j).torsion_translate g).symm

end QOU.HyperbolicVolume.Neumann
