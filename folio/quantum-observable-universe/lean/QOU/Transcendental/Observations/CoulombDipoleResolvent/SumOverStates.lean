import QOU.Transcendental.Observations.CoulombDipoleResolvent.BetheLogOneS
import QOU.Transcendental.Observations.CoulombDipoleResolvent.SpectralBridge

/-!
# The Coulomb dipole resolvent: `bethe_log_sum_over_states`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 bethe_log_sum_over_states
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- **The Bethe logarithm as a mean over states.** If `μ` is the spectral measure of the 1s dipole (total mass `‖v‖²`, first moment `⟨v, (H − E)v⟩`, resolvent `matS`), then `∫ x ln(x/p²) dμ / ∫ x dμ` is the same number. The existence of `μ` is completeness of the spectrum, a hypothesis here. -/
theorem bethe_log_sum_over_states {p : ℝ} (hp : 0 < p) (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hpos : ∀ᵐ x ∂μ, 0 < x) (h1 : Integrable (fun x : ℝ => x) μ)
    (h2 : Integrable (fun x : ℝ => x * log x) μ)
    (hmass : ∫ _x, (1:ℝ) ∂μ = 1 / (4 * p ^ 3)) (hform : ∫ x, x ∂μ = 1 / p)
    (hres : ∀ k, 0 < k → ∫ x, 1 / (x + k) ∂μ = matS p (√(p ^ 2 + k))) :
    p * ∫ x, x * log (x / p ^ 2) ∂μ
      = 2 + 4 * log 2 + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y) := by
  have hb := (spectral_bridge μ hpos h1 h2).const_mul p
  have hlim := bethe_log_oneS hp
  have e : p * ∫ x, x * log (x / p ^ 2) ∂μ = p * ∫ x, x * log x ∂μ - log (p ^ 2) := by
    have : ∫ x, x * log (x / p ^ 2) ∂μ = ∫ x, x * log x ∂μ - (∫ x, x ∂μ) * log (p ^ 2) := by
      rw [← MeasureTheory.integral_mul_const, ← MeasureTheory.integral_sub h2 (h1.mul_const _)]
      refine integral_congr_ae ?_
      filter_upwards [hpos] with x hx
      rw [log_div hx.ne' (by positivity)]; ring
    rw [this, hform]; field_simp
  rw [e]
  refine tendsto_nhds_unique (hb.sub_const (log (p ^ 2))) (hlim.congr' ?_)
  filter_upwards [eventually_gt_atTop 0] with K hK
  have hin : ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂μ
      = ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k))) := by
    rw [intervalIntegral.integral_of_le hK.le, intervalIntegral.integral_of_le hK.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
    have hk0 : 0 < k := hk.1
    have hi : Integrable (fun x : ℝ => 1 / (x + k)) μ := by
      refine (integrable_const (1 / k)).mono'
        (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
      filter_upwards [hpos] with x hx
      rw [Real.norm_of_nonneg (by positivity)]
      exact one_div_le_one_div_of_le hk0 (by linarith)
    rw [← hmass, ← hres k hk0, ← MeasureTheory.integral_const_mul,
      ← MeasureTheory.integral_sub (integrable_const _) (hi.const_mul k)]
    refine integral_congr_ae ?_
    filter_upwards [hpos] with x hx
    have : x + k ≠ 0 := by positivity
    field_simp; ring
  rw [hin, hform, log_div hK.ne' (by positivity)]
  field_simp
  ring

end QOU.Observations.CoulombDipoleResolvent
