import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.HasSumThetaNat

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `half_pow`

A step of `ThetaDual`.

Archimedean step: T2 half_pow
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The rate of the dual series. -/
noncomputable def rate (N : ℕ) : ℝ := π / (2 * N ^ 2)

/-- The coefficients of the dual series. -/
noncomputable def dualCoeff (N : ℕ) (g : ℤ → ℂ) (m : ℕ) : ℂ :=
  exp (π / 4 * I) / (Real.sqrt 2 * N) * sq (four N g) m

theorem half_pow {N : ℕ} (hN : 0 < N) {ζ : ℂ} (h0 : 0 < ζ.im) (h1 : ζ.im < π) :
    1 / (-I * (2 * N ^ 2 * exp ζ)) ^ (1 / 2 : ℂ) * exp ((((-3 / 2 : ℝ) : ℂ) + 2) * ζ) =
      exp (π / 4 * I) / (Real.sqrt 2 * N) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have e0 : -I * (2 * N ^ 2 * exp ζ) = exp ((Real.log (2 * N ^ 2) : ℝ) + ζ - π / 2 * I) := by
    rw [exp_sub, exp_add, exp_pi_div_two_mul_I, ← ofReal_exp, Real.exp_log (by positivity)]
    rw [div_I]; push_cast; ring
  have e1 : (-I * (2 * N ^ 2 * exp ζ)) ^ (1 / 2 : ℂ) =
      (Real.sqrt 2 * N : ℝ) * exp (ζ / 2 - π / 4 * I) := by
    rw [e0, cpow_def_of_ne_zero (exp_ne_zero _), log_exp]
    · rw [show ((Real.log (2 * N ^ 2) : ℝ) + ζ - π / 2 * I) * (1 / 2 : ℂ) =
        ((Real.log (2 * N ^ 2) / 2 : ℝ) : ℂ) + (ζ / 2 - π / 4 * I) by push_cast; ring, exp_add,
        ← ofReal_exp]
      congr 2
      rw [Real.exp_half, Real.exp_log (by positivity), Real.sqrt_mul (by norm_num),
        Real.sqrt_sq hN'.le]
    · simp; linarith [Real.pi_pos]
    · simp; linarith [Real.pi_pos]
  have hs : (Real.sqrt 2 * N : ℂ) ≠ 0 := by
    have : (0 : ℝ) < Real.sqrt 2 * N := by positivity
    exact_mod_cast this.ne'
  rw [e1, show (((-3 / 2 : ℝ) : ℂ) + 2) * ζ = (ζ / 2 - π / 4 * I) + π / 4 * I by push_cast; ring,
    exp_add]
  push_cast
  have := exp_ne_zero (ζ / 2 - π / 4 * I)
  field_simp

end MathlibExt.PartialTheta
