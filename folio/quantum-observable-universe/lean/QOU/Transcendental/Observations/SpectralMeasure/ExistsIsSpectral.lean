import QOU.Transcendental.Observations.SpectralMeasure.CfcMulApply

/-!
# SpectralMeasure: `exists_isSpectral`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 exists_isSpectral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- **Existence of the spectral measure.** -/
theorem exists_isSpectral (hK : IsSelfAdjoint K) (x : V) : ∃ ν : Measure ℝ, IsSpectral K x ν := by
  haveI : CompactSpace (spectrum ℝ K) := isCompact_iff_compactSpace.1 (spectrum.isCompact K)
  let Λ₀ : C_c(spectrum ℝ K, ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun f => (⟪x, cfcHom hK f.toContinuousMap x⟫).re
      map_add' := fun f g => by
        have : (f + g).toContinuousMap = f.toContinuousMap + g.toContinuousMap := rfl
        rw [this, map_add, ContinuousLinearMap.add_apply, inner_add_right, Complex.add_re]
      map_smul' := fun r f => by
        have : (r • f).toContinuousMap = r • f.toContinuousMap := rfl
        rw [this, map_smul, ContinuousLinearMap.smul_apply, RingHom.id_apply, smul_eq_mul,
          ← Complex.coe_smul, inner_smul_right, Complex.re_ofReal_mul] }
  let Λ : C_c(spectrum ℝ K, ℝ) →ₚ[ℝ] ℝ := PositiveLinearMap.mk₀ Λ₀ (by
    intro f hf
    let g : C(spectrum ℝ K, ℝ) := ⟨fun s => √(f s), f.continuous.sqrt⟩
    have hg : f.toContinuousMap = g * g := by
      ext s; exact (Real.mul_self_sqrt (hf s)).symm
    have hs : IsSelfAdjoint (cfcHom hK g) := cfcHom_predicate hK g
    show 0 ≤ (⟪x, cfcHom hK f.toContinuousMap x⟫).re
    have h1 : ⟪cfcHom hK g x, cfcHom hK g x⟫ = ⟪x, cfcHom hK g (cfcHom hK g x)⟫ :=
      hs.isSymmetric x _
    rw [hg, map_mul, ContinuousLinearMap.mul_apply, ← h1]
    exact inner_self_nonneg (𝕜 := ℂ))
  let ρ := RealRMK.rieszMeasure Λ
  haveI : ρ.Regular := MeasureTheory.Content.regular _
  have hρ : IsFiniteMeasure ρ := ⟨isCompact_univ.measure_lt_top⟩
  have hv : MeasurableEmbedding (Subtype.val : spectrum ℝ K → ℝ) :=
    MeasurableEmbedding.subtype_coe (spectrum.isCompact K).measurableSet
  refine ⟨ρ.map Subtype.val, inferInstance, ?_, fun f hf => ?_⟩
  · obtain ⟨M, hM⟩ := (spectrum.isCompact (𝕜 := ℝ) K).isBounded.exists_norm_le
    exact ⟨M, (hv.ae_map_iff).2 (Eventually.of_forall fun s => hM s s.2)⟩
  · rw [hv.integral_map]
    let f' : C_c(spectrum ℝ K, ℝ) := ⟨⟨fun s => f s, hf.comp continuous_subtype_val⟩,
      HasCompactSupport.of_compactSpace _⟩
    have h := RealRMK.integral_rieszMeasure Λ f'
    rw [cfc_apply f K hK hf.continuousOn]
    exact h

end QOU.Transcendental.Observations.SpectralMeasure
