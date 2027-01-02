import QOU.Transcendental.MathlibExt.ConvergentSeries.Eval
import Mathlib.Analysis.Analytic.IsolatedZeros

/-!
# The value of a convergent power series is an analytic function

`hasFPowerSeriesAt_ev`: the value near `0` is analytic, and its Taylor coefficients are the given ones.

Archimedean step: T3 `hasFPowerSeriesAt_ev`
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
      try exact le_rfl
  refine ⟨P, hP, ENNReal.ofReal r, hrad, ENNReal.ofReal_pos.2 hr, fun {y} hy => ?_⟩
  have hy' : ‖y‖ ≤ r := by
    rw [Metric.mem_eball, edist_zero_right, ← ofReal_norm, ENNReal.ofReal_lt_ofReal_iff hr] at hy
    exact hy.le
  rw [zero_add]
  simp only [hP]
  exact (summable_ev p hy').of_norm.hasSum

end ConvergentSeries
