import QOU.Transcendental.MathlibExt.MedianSum.Dual.IntegralPowMulExpReal

/-!
# Ray integrals of a function with a second expansion at `0`: `re_rate`

A step of `Dual`.

Archimedean step: T2 re_rate
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem re_rate (lam β : ℝ) (m : ℕ) :
    (I * lam * m * exp (-(β * I))).re = lam * m * Real.sin β := by
  have h : exp (-(β * I)) = ((Real.cos β : ℝ) : ℂ) - (Real.sin β : ℝ) * I := by
    rw [show -((β : ℂ) * I) = ((-β : ℝ) : ℂ) * I by push_cast; ring, exp_mul_I]
    push_cast
    rw [cos_neg, sin_neg]; ring
  rw [h, show I * lam * m * (((Real.cos β : ℝ) : ℂ) - (Real.sin β : ℝ) * I) =
    ((lam * m * Real.sin β : ℝ) : ℂ) + ((lam * m * Real.cos β : ℝ) : ℂ) * I by
      push_cast; linear_combination (-(lam : ℂ) * m * sin β) * I_sq]
  rw [add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]

end MathlibExt.MedianSum
