import QOU.Transcendental.MathlibExt.ConeMeasure.ContinuousDetSandwich

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 7 of 11: `setLIntegral_le_det`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.setLIntegral_le_det`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

omit [CompleteSpace A] in
/-- The change of variables `x ↦ g x g*`. -/
theorem setLIntegral_le_det {Y B : Set (Herm A)} (hY : MeasurableSet Y) {ψ : Herm A → ℝ≥0∞}
    (hψ : Measurable ψ) {g : Aˣ}
    (hB : ∀ y ∈ Y, sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) y ∈ B) :
    ∫⁻ x in Y, ψ x ∂ν ≤
      ENNReal.ofReal |LinearMap.det (sandwich (g : A) (star (g : A)) : Herm A →ₗ[ℝ] Herm A)| *
        ∫⁻ x in B, ψ (sandwich (g : A) (star (g : A)) x) ∂ν := by
  let E : Herm A →L[ℝ] Herm A := sandwich (g : A) (star (g : A))
  have h₃ : LinearMap.det (E : Herm A →ₗ[ℝ] Herm A) ≠ 0 := by
    have h₄ : (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) : Herm A →ₗ[ℝ] Herm A) ∘ₗ
        (E : Herm A →ₗ[ℝ] Herm A) = LinearMap.id := LinearMap.ext fun x => sandwich_inv_sandwich g x
    have h₅ := congrArg LinearMap.det h₄
    rw [LinearMap.det_comp, LinearMap.det_id] at h₅
    exact right_ne_zero_of_mul_eq_one h₅
  have h₅ : ν = ENNReal.ofReal |LinearMap.det (E : Herm A →ₗ[ℝ] Herm A)| • ν.map E := by
    refine Eq.trans ?_ (congrArg _ (Measure.map_linearMap_addHaar_eq_smul_addHaar ν h₃).symm)
    rw [smul_smul, ← ENNReal.ofReal_mul (abs_nonneg _), ← abs_mul, mul_inv_cancel₀ h₃, abs_one,
      ENNReal.ofReal_one, one_smul]
  conv_lhs => rw [h₅]
  rw [Measure.restrict_smul, lintegral_smul_measure, smul_eq_mul,
    setLIntegral_map hY hψ E.continuous.measurable]
  refine mul_le_mul_left' (lintegral_mono_set fun x hx => ?_) _
  have h₆ := hB _ hx
  change sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (sandwich (g : A) (star (g : A)) x) ∈ B at h₆
  rwa [sandwich_inv_sandwich] at h₆

end MathlibExt.HermitianSquares
