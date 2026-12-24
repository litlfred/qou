/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.BiotSavartNorm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelBound
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.NormBoundNonneg
import QOU.Transcendental.MathlibExt.SchurTest

/-!
# DeTurck–Gluck on `S³` and `H³`: the Biot–Savart field is square integrable

Parallel transport is an isometry and `∇_y d` a unit vector, so the Biot–Savart operator is bounded
by the integral operator with kernel `|φ'(d(x, y))|` (`enorm_biotSavartM_le`). As `|φ'|` decreases
with the distance, its integral over `Ω` is largest when `Ω` is the ball about the pole, where it is
`N(R)` (`lintegral_absDeriv_le`). Schur's test gives the bound.

Archimedean step: T3 `lintegral_sq_biotSavartM_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

/-- The square integral of the Biot–Savart field over `Ω` is at most `N(R)² |V|²`. -/
theorem lintegral_sq_biotSavartM_le {Ω : Set X.M} (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R)
    (hRπ : g = .sphere → R ≤ π) (hvol : X.vol Ω = ENNReal.ofReal (ballVolume g R))
    {V : X.M → E3} (hV : ContinuousOn V Ω) :
    ∫⁻ y in Ω, ‖biotSavartM X Ω V y‖ₑ ^ 2 ∂X.vol
      ≤ ENNReal.ofReal (normBound g R ^ 2 * l2sq X.vol Ω V) := by
  have hm : MeasurableSet Ω := hΩ.measurableSet
  have hN : 0 ≤ normBound g R := normBound_nonneg hR hRπ
  have hVm : AEStronglyMeasurable V (X.vol.restrict Ω) :=
    hV.aestronglyMeasurable_of_isCompact hΩ hm
  -- Schur's test on the compact metric space `Ω`
  haveI : CompactSpace Ω := isCompact_iff_compactSpace.mp hΩ
  let ν : Measure Ω := X.vol.comap Subtype.val
  haveI : IsFiniteMeasure ν := ⟨by
    rw [Measure.comap_apply _ Subtype.val_injective
      (fun s hs => (MeasurableEmbedding.subtype_coe hm).measurableSet_image.mpr hs) _
      MeasurableSet.univ, image_univ, Subtype.range_coe, hvol]
    exact ENNReal.ofReal_lt_top⟩
  have hsub : ∀ f : X.M → ENNReal, ∫⁻ x in Ω, f x ∂X.vol = ∫⁻ x : Ω, f x ∂ν :=
    fun f => (lintegral_subtype_comap hm f).symm
  let K : Ω → Ω → ENNReal := fun x y => ENNReal.ofReal |deriv (kernel g) (dist x y)|
  have hK : Measurable (Function.uncurry K) :=
    ((continuous_abs.measurable.comp (measurable_deriv _)).comp measurable_dist).ennreal_ofReal
  have h₁ : ∀ y : Ω, ∫⁻ x, K x y ∂ν ≤ ENNReal.ofReal (normBound g R) := fun y => by
    refine le_trans (le_of_eq ?_) (lintegral_absDeriv_le X hm hR hRπ hvol y)
    exact (hsub fun x => ENNReal.ofReal |deriv (kernel g) (dist x (y : X.M))|).symm
  have h₂ : ∀ x : Ω, ∫⁻ y, K x y ∂ν ≤ ENNReal.ofReal (normBound g R) := fun x => by
    refine le_trans (le_of_eq (lintegral_congr fun y => ?_)) (h₁ x)
    simp only [K, dist_comm x y]
  have hve : AEMeasurable (fun x : Ω => ‖V x‖ₑ) ν :=
    (continuousOn_iff_continuous_restrict.mp hV).enorm.measurable.aemeasurable
  have schur := MathlibExt.lintegral_sq_kernel_le hK hve h₁ h₂
  have hV2 : IntegrableOn (fun x => ‖V x‖ ^ 2) Ω X.vol := by
    obtain ⟨C, hC⟩ := hΩ.exists_bound_of_continuousOn (hV.norm.pow 2)
    haveI : IsFiniteMeasure (X.vol.restrict Ω) :=
      ⟨by rw [Measure.restrict_apply_univ, hvol]; exact ENNReal.ofReal_lt_top⟩
    exact Integrable.of_bound (hVm.norm.pow 2) C
      ((ae_restrict_iff' hm).mpr (Eventually.of_forall hC))
  have hVe : ∫⁻ x in Ω, ‖V x‖ₑ ^ 2 ∂X.vol = ENNReal.ofReal (l2sq X.vol Ω V) := by
    rw [l2sq, ofReal_integral_eq_lintegral_ofReal hV2
      (Eventually.of_forall fun x => by positivity)]
    refine lintegral_congr fun x => ?_
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  calc _ ≤ ∫⁻ y in Ω, (∫⁻ x in Ω, ‖V x‖ₑ *
            ENNReal.ofReal |deriv (kernel g) (dist x y)| ∂X.vol) ^ 2 ∂X.vol :=
        lintegral_mono fun y => pow_le_pow_left' (enorm_biotSavartM_le X Ω V y) 2
    _ = ∫⁻ y : Ω, (∫⁻ x : Ω, ‖V x‖ₑ * K x y ∂ν) ^ 2 ∂ν := by
        rw [hsub]
        refine lintegral_congr fun y => ?_
        rw [hsub]
        rfl
    _ ≤ ENNReal.ofReal (normBound g R) ^ 2 * ∫⁻ x : Ω, ‖V x‖ₑ ^ 2 ∂ν := schur
    _ = _ := by
        rw [← hsub fun x => ‖V x‖ₑ ^ 2, hVe, ENNReal.ofReal_mul (by positivity),
          ENNReal.ofReal_pow hN]

end QOU.FluidDynamics.DeTurckGluck
