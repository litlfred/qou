import QOU.Transcendental.MathlibExt.MedianSum.QSeries
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Cauchy's estimate for a `q`-series: `norm_coeff_le_of_circle`

A step of `CoeffBound`.

Archimedean step: T2 norm_coeff_le_of_circle
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem norm_coeff_le_of_circle {a : ℕ → ℂ}
    (ha : ∀ ρ : ℝ, 0 < ρ → ρ < 1 → Summable fun n : ℕ => ‖a n‖ * ρ ^ n) {R M : ℝ} (hR : 0 < R)
    (hR1 : R < 1) (hM : ∀ q : ℂ, ‖q‖ = R → ‖∑' n : ℕ, a n * q ^ n‖ ≤ M) (n : ℕ) :
    ‖a n‖ ≤ M * R⁻¹ ^ n := by
  obtain ⟨ρ, h1, h2⟩ := exists_between hR1
  lift ρ to NNReal using (hR.trans h1).le
  lift R to NNReal using hR.le
  have hρ : (0 : ℝ) < ρ := hR.trans h1
  have hp : HasFPowerSeriesOnBall (fun q : ℂ => ∑' n : ℕ, a n * q ^ n)
      (FormalMultilinearSeries.ofScalars ℂ a) 0 ρ :=
    { r_le := FormalMultilinearSeries.le_radius_of_summable_norm _
        ((ha ρ hρ h2).congr fun n => by rw [FormalMultilinearSeries.ofScalars_norm])
      r_pos := by exact_mod_cast hρ
      hasSum := fun {y} hy => by
        have hy' : ‖y‖ ≤ ρ := by
          have := EMetric.mem_ball.1 hy
          rw [edist_zero_right, ← ofReal_norm_eq_enorm, ENNReal.ofReal_lt_coe_iff (norm_nonneg _)]
              at this
          exact this.le
        have hs : Summable fun n : ℕ => a n * y ^ n := by
          refine Summable.of_norm_bounded (ha ρ hρ h2) fun n => ?_
          rw [norm_mul, norm_pow]; gcongr
        simpa only [FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul, zero_add] using
            hs.hasSum }
  have hd : DifferentiableOn ℂ (fun q : ℂ => ∑' n : ℕ, a n * q ^ n) (Metric.closedBall 0 R) := by
    refine hp.differentiableOn.mono fun x hx => ?_
    rw [EMetric.mem_ball, edist_zero_right, ← ofReal_norm_eq_enorm,
      ENNReal.ofReal_lt_coe_iff (norm_nonneg _)]
    exact (mem_closedBall_zero_iff.1 hx).trans_lt h1
  have hc := (hd.hasFPowerSeriesOnBall (by exact_mod_cast hR)).hasFPowerSeriesAt
  have he := hp.hasFPowerSeriesAt.eq_formalMultilinearSeries hc
  have h3 := norm_cauchyPowerSeries_le (fun q : ℂ => ∑' n : ℕ, a n * q ^ n) 0 (R : ℝ) n
  rw [← he, FormalMultilinearSeries.ofScalars_norm, abs_of_pos hR] at h3
  refine h3.trans ?_
  gcongr
  have h4 : ∫ θ in (0 : ℝ)..2 * Real.pi, ‖∑' n : ℕ, a n * circleMap 0 R θ ^ n‖ ≤
      ∫ θ in (0 : ℝ)..2 * Real.pi, M := by
    refine intervalIntegral.integral_mono_on (by positivity) ?_ (by simp) fun θ _ =>
      hM _ (by simp)
    refine ContinuousOn.intervalIntegrable ?_
    refine (hd.continuousOn.comp (continuous_circleMap 0 R).continuousOn fun θ _ => ?_).norm
    simp
  rw [intervalIntegral.integral_const, sub_zero, smul_eq_mul] at h4
  calc _ ≤ (2 * Real.pi)⁻¹ * (2 * Real.pi * M) := by gcongr
    _ = M := by have := Real.pi_pos; field_simp

end MathlibExt.MedianSum
