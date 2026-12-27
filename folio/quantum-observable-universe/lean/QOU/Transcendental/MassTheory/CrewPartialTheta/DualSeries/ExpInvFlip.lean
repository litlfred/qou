import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.EvenPeriodicFour

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `exp_invFlip`

A step of `DualSeries`.

Archimedean step: T2 exp_invFlip
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The point `-1 / (4 N² w)`. -/
noncomputable def flipPoint (N : ℕ) (w : ℂ) : ℂ := -1 / (4 * N ^ 2 * w)

theorem exp_invFlip (hN : 0 < N) (ζ : ℂ) :
    exp (invFlip (Real.log (4 * N ^ 2)) ζ) = flipPoint N (exp ζ) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [invFlip, exp_sub, exp_add, exp_neg, exp_pi_mul_I, ← ofReal_exp, Real.exp_log (by positivity),
    flipPoint]
  push_cast
  have := exp_ne_zero ζ
  field_simp

end MathlibExt.PartialTheta
