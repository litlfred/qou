import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Cusp.ExtendsOfNe

/-!
# McSpirit–Rolen, Theorem 1.5: the Type-6 obstruction at a rational cusp: `log_div_of_re`

A step of `Type6Cusp`.

Archimedean step: T2 log_div_of_re
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The logarithm of a quotient, if numerator and quotient are in the right half-plane. -/
theorem log_div_of_re {x D : ℂ} (hx : 0 < x.re) (hD : D ≠ 0) (h : 0 < (x / D).re) :
    log (x / D) = log x - log D := by
  have hx0 : x ≠ 0 := by rintro rfl; simp at hx
  have h1 : exp (log (x / D)) = exp (log x - log D) := by
    rw [exp_sub, exp_log hx0, exp_log hD, exp_log (div_ne_zero hx0 hD)]
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 h1
  have a1 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl hx))
  have a2 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl h))
  have a3 := neg_pi_lt_arg D
  have a4 := arg_le_pi D
  have h2 := congrArg Complex.im hn
  simp only [log_im, add_im, sub_im, show (n : ℂ) * (2 * π * I) = ((n * (2 * π) : ℝ) : ℂ) * I by
    push_cast; ring, im_ofReal_mul, I_im, mul_one] at h2
  have hpi := Real.pi_pos
  have h3 : (n : ℝ) < 1 := by nlinarith
  have h4 : (-1 : ℝ) < n := by nlinarith
  have h5 : n = 0 := by
    have : n < 1 := by exact_mod_cast h3
    have : -1 < n := by exact_mod_cast h4
    omega
  rw [hn, h5]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
