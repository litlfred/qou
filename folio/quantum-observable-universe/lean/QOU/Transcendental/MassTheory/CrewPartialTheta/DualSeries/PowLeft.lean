import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.PowRight

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `pow_left`

A step of `DualSeries`.

Archimedean step: T2 pow_left
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem pow_left {w : ℂ} (h0 : π / 2 < w.arg) :
    (1 / (I * w)) ^ (3 / 2 : ℂ) = exp (π / 4 * I) * exp (-(3 / 2 * log w)) := by
  have hw0 : w ≠ 0 := fun h => by simp [h] at h0; linarith [Real.pi_pos]
  have h2 : 1 / (I * w) = exp (3 * π / 2 * I - log w) := by
    rw [exp_sub, exp_log hw0, show 3 * π / 2 * I = π * I + π / 2 * I by ring, exp_add,
      exp_pi_mul_I, exp_pi_div_two_mul_I, one_div, mul_inv, div_eq_mul_inv, inv_I]; ring
  have him : (3 * π / 2 * I - log w).im = 3 * π / 2 - w.arg := by
    rw [show (3 * π / 2 * I : ℂ) = ((3 * π / 2 : ℝ) : ℂ) * I by push_cast; ring]
    simp [log_im]
  rw [h2, cpow_def_of_ne_zero (exp_ne_zero _), log_exp (by rw [him]; linarith [arg_le_pi w])
    (by rw [him]; linarith)]
  rw [← exp_add, show (3 * π / 2 * I - log w) * (3 / 2 : ℂ) =
    π / 4 * I + -(3 / 2 * log w) + 2 * π * I by ring, exp_periodic]

end MathlibExt.PartialTheta
