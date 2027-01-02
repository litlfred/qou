import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv

/-!
# The logarithm of 1 + e^{πiz}

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 log_one_add_exp
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `log(1 + e^{πiz}) = log(2 cos(πz/2)) + πiz/2` on the strip `|Re z| < 1`. -/
theorem log_one_add_exp {z : ℂ} (hz : |z.re| < 1) :
    log (1 + exp (Real.pi * I * z)) = heightDer z + Real.pi * I * z / 2 := by
  have pi := Real.pi_pos
  obtain ⟨x1, x2⟩ := abs_lt.1 hz
  have s := (hasDerivAt_height hz).1
  have ne := slitPlane_ne_zero s
  have e : 1 + exp (Real.pi * I * z) = 2 * cos (Real.pi * z / 2) * exp (Real.pi * I * z / 2) := by
    rw [two_cos, add_mul, ← exp_add, ← exp_add, add_comm]
    congr 1
    · congr 1; ring
    · rw [← exp_zero]; congr 1; ring
  -- the argument of the cosine is smaller than π/2
  have re : 0 < (2 * cos (Real.pi * z / 2)).re := by
    have h : (Real.pi * z / 2 : ℂ) = ((Real.pi * z.re / 2 : ℝ) : ℂ) + ((Real.pi * z.im / 2 : ℝ) : ℂ) * I := by
      conv_lhs => rw [← re_add_im z]
      push_cast; ring
    rw [show (2 * cos (Real.pi * z / 2) : ℂ) = ((2 : ℝ) : ℂ) * cos (Real.pi * z / 2) by norm_num, re_ofReal_mul, h, cos_add_mul_I, ← ofReal_cos, ← ofReal_cosh,
      ← ofReal_sin, ← ofReal_sinh, sub_re, ← ofReal_mul, ← ofReal_mul, ofReal_re, re_ofReal_mul, I_re, mul_zero, sub_zero]
    have := Real.cos_pos_of_mem_Ioo (x := Real.pi * z.re / 2) ⟨by nlinarith, by nlinarith⟩
    have := Real.cosh_pos (Real.pi * z.im / 2)
    positivity
  have a := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl re))
  have im : (Real.pi * I * z / 2).im = Real.pi * z.re / 2 := by
    rw [show (Real.pi * I * z / 2 : ℂ) = ((Real.pi / 2 : ℝ) : ℂ) * (I * z) by push_cast; ring, im_ofReal_mul, I_mul_im]; ring
  rw [e, heightDer]
  have b1 : -Real.pi < (log (2 * cos (Real.pi * z / 2)) + Real.pi * I * z / 2).im := by
    rw [add_im, log_im, im]; nlinarith [a.1]
  have b2 : (log (2 * cos (Real.pi * z / 2)) + Real.pi * I * z / 2).im ≤ Real.pi := by
    rw [add_im, log_im, im]; nlinarith [a.2]
  rw [← log_exp b1 b2, exp_add, exp_log ne]

end Complex.StateHeight
