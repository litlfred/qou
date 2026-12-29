import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.EvenPeriodicRaySubRay

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `pow_right`

A step of `DualSeries`.

Archimedean step: T2 pow_right
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem pow_right {w : ℂ} (h0 : 0 < w.arg) (h1 : w.arg < π / 2) :
    (1 / (I * w)) ^ (3 / 2 : ℂ) = -exp (π / 4 * I) * exp (-(3 / 2 * log w)) := by
  have hw0 : w ≠ 0 := fun h => by simp [h] at h0
  have h2 : 1 / (I * w) = exp (-(π / 2 * I) - log w) := by
    rw [exp_sub, exp_log hw0, exp_neg, exp_pi_div_two_mul_I, one_div, mul_inv, div_eq_mul_inv]
  have him : (-(π / 2 * I) - log w).im = -(π / 2) - w.arg := by simp [log_im]
  rw [h2, cpow_def_of_ne_zero (exp_ne_zero _), log_exp (by rw [him]; linarith)
    (by rw [him]; linarith [Real.pi_pos])]
  rw [← neg_one_mul (exp (π / 4 * I)), show (-1 : ℂ) = exp (-(π * I)) by
    rw [exp_neg, exp_pi_mul_I]; norm_num, ← exp_add, ← exp_add]
  congr 1; ring

end MathlibExt.PartialTheta
