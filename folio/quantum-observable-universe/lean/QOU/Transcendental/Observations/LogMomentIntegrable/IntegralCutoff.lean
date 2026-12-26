import QOU.Transcendental.Observations.LogMomentIntegrable.LevelIntegrable

/-!
# LogMomentIntegrable: `integral_cutoff`

One archimedean statement of `QOU.Transcendental.Observations.LogMomentIntegrable`.

Archimedean step: T2 integral_cutoff
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.LogMomentIntegrable

open Real MeasureTheory Set Filter Topology
open QOU.Observations.CoulombDipoleResolvent

variable {μ : Measure ℝ} [IsFiniteMeasure μ]

/-- The photon integral up to `K`, exchanged with the sum over states. -/
theorem integral_cutoff (hpos : ∀ᵐ x ∂μ, 0 < x) {K : ℝ} (hK0 : 0 ≤ K) :
    ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ = ∫ x, x * (log (K + x) - log x) ∂μ := by
  have hin : ∀ᵐ x ∂μ, ∫ k in Ioc 0 K, x / (x + k) = x * (log (K + x) - log x) := by
    filter_upwards [hpos] with x hx
    rw [← intervalIntegral.integral_of_le hK0]; exact one_level hx hK0
  have hprod : Integrable (Function.uncurry fun (k x : ℝ) => x / (x + k))
      ((volume.restrict (Ioc 0 K)).prod μ) := by
    rw [integrable_prod_iff'
      (by apply Measurable.aestronglyMeasurable; unfold Function.uncurry; fun_prop)]
    constructor
    · filter_upwards [hpos] with x hx
      have : ContinuousOn (fun k : ℝ => x / (x + k)) (Icc 0 K) := fun k hk => by
        have h0 : x + k ≠ 0 := by linarith [hk.1]
        exact ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption))
      exact (this.integrableOn_Icc).mono_set Ioc_subset_Icc_self
    · refine (level_integrable hpos hK0).congr ?_
      filter_upwards [hpos, hin] with x hx hx'
      rw [← hx']
      refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
      simp only [Function.uncurry]
      rw [Real.norm_of_nonneg (div_nonneg hx.le (by linarith [hk.1]))]
  rw [intervalIntegral.integral_of_le hK0, integral_integral_swap hprod, integral_congr_ae hin]

end QOU.Transcendental.Observations.LogMomentIntegrable
