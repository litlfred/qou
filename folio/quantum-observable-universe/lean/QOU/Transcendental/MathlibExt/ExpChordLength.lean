/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# A chord of the unit circle is at most its arc

`|e^{ix} - e^{iy}| ≤ |x - y|` for real `x`, `y`.

Archimedean step: T3 `norm_exp_mul_I_sub_le`
-/

set_option autoImplicit false

namespace Complex

/-- **A chord of the unit circle is at most its arc.** -/
theorem norm_exp_mul_I_sub_le (x y : ℝ) :
    ‖Complex.exp (x * Complex.I) - Complex.exp (y * Complex.I)‖ ≤ |x - y| := by
  have e : Complex.exp (x * Complex.I) - Complex.exp (y * Complex.I) =
      Complex.exp (y * Complex.I) * (Complex.exp ((x - y : ℝ) * Complex.I) - 1) := by
    rw [mul_sub, ← Complex.exp_add, mul_one]
    congr 2
    push_cast
    ring
  rw [e, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]
  generalize x - y = z
  refine abs_le_of_sq_le_sq' ?_ (abs_nonneg z) |>.2
  rw [Complex.sq_norm, Complex.normSq_apply, sq_abs, Complex.sub_re, Complex.sub_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Complex.one_re, Complex.one_im]
  nlinarith [Real.one_sub_sq_div_two_le_cos (x := z), Real.sin_sq_add_cos_sq z]

end Complex
