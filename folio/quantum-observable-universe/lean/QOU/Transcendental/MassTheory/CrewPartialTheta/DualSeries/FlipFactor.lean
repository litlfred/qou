import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.ThetaFlip

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `flip_factor`

A step of `DualSeries`.

Archimedean step: T2 flip_factor
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The common factor of the two reflected rays. -/
theorem flip_factor (hN : 0 < N) (w : ℂ) (s : ℝ) :
    exp ((((-3 / 2 : ℝ) : ℂ) + 1) * (π * I - (Real.log (4 * N ^ 2) : ℝ)) +
      ((-3 / 2 : ℝ) : ℂ) * (s * π * I - log w)) =
    -I * (2 * N) * exp (-(3 / 2 * s) * (π * I)) * exp (3 / 2 * log w) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : exp ((Real.log (4 * N ^ 2) / 2 : ℝ) : ℂ) = 2 * N := by
    rw [← ofReal_exp, Real.exp_half, Real.exp_log (by positivity),
      show (4 * N ^ 2 : ℝ) = (2 * N) ^ 2 by ring, Real.sqrt_sq (by positivity)]
    push_cast; rfl
  have h2 : exp (-(π / 2 * I)) = -I := by rw [exp_neg, exp_pi_div_two_mul_I, inv_I]
  rw [← h1, ← h2, ← exp_add, ← exp_add, ← exp_add]; congr 1; push_cast; ring

end MathlibExt.PartialTheta
