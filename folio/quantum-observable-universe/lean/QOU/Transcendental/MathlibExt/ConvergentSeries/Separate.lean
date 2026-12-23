import QOU.Transcendental.MathlibExt.ConvergentSeries.Eval
import Mathlib.Analysis.Analytic.IsolatedZeros

/-!
# A convergent power series that vanishes near `0` often is zero

Archimedean step: T3 `eq_zero_of_frequently`
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries Filter Topology

/-- The value is an analytic function with the given coefficients. -/
theorem hasFPowerSeriesAt_ev {r : ℝ} (hr : 0 < r) (p : Conv r hr.le) : ∃ P : FormalMultilinearSeries ℂ ℂ ℂ,
    (∀ (n : ℕ) (y : ℂ), P n (fun _ => y) = coeff n p.1 * y ^ n) ∧ HasFPowerSeriesAt (fun κ => ∑' n, coeff n p.1 * κ ^ n) P 0 := by
  let P : FormalMultilinearSeries ℂ ℂ ℂ := .ofScalars ℂ fun n => coeff n p.1
  have hP : ∀ (n : ℕ) (y : ℂ), P n (fun _ => y) = coeff n p.1 * y ^ n := fun n y => by
    rw [FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul]
  have hrad : ENNReal.ofReal r ≤ P.radius := by
    refine FormalMultilinearSeries.le_radius_of_summable _ (r := ⟨r, hr.le⟩) ?_ |>.trans' ?_
    · refine p.2.congr fun n => ?_
      rw [FormalMultilinearSeries.ofScalars_norm]; rfl
    · rw [ENNReal.ofReal, Real.toNNReal_of_nonneg hr.le]
  refine ⟨P, hP, ENNReal.ofReal r, hrad, ENNReal.ofReal_pos.2 hr, fun {y} hy => ?_⟩
  have hy' : ‖y‖ ≤ r := by
    rw [EMetric.mem_ball, edist_zero_right, ← ofReal_norm, ENNReal.ofReal_lt_ofReal_iff hr] at hy
    exact hy.le
  rw [zero_add]
  simp only [hP]
  exact (summable_ev p hy').of_norm.hasSum

theorem eq_zero_of_frequently {r : ℝ} (hr : 0 < r) (p : Conv r hr.le) (h : ∃ᶠ κ in 𝓝[≠] (0 : ℂ), ∀ hκ : ‖κ‖ ≤ r, ev hr.le hκ p = 0) : p = 0 := by
  obtain ⟨P, hP, hf⟩ := hasFPowerSeriesAt_ev hr p
  have hP0 : P = 0 := by
    by_contra hne
    refine h ?_
    filter_upwards [hf.locally_ne_zero hne, nhdsWithin_le_nhds (Metric.closedBall_mem_nhds (0 : ℂ) hr)] with κ h1 h2 h3
    exact h1 (h3 (mem_closedBall_zero_iff.1 h2))
  refine Subtype.ext (PowerSeries.ext fun n => ?_)
  have h2 := hP n 1
  rw [hP0, one_pow, mul_one] at h2
  exact h2.symm

end ConvergentSeries
