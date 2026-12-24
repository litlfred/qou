/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# The logarithm of a quotient of two numbers in the right half-plane

Archimedean step: T3 log_div_of_re_pos
-/

set_option autoImplicit false

namespace QOU.MathlibExt

/-- For `a`, `b` with positive real part, `log (a / b) = log a - log b`, and `a / b` is off the
negative real axis: the two arguments differ by less than `π`. -/
theorem log_div_of_re_pos {a b : ℂ} (ha : 0 < a.re) (hb : 0 < b.re) :
    Complex.log (a / b) = Complex.log a - Complex.log b ∧ a / b ∈ Complex.slitPlane := by
  have ha0 : a ≠ 0 := fun h => by simp [h] at ha
  have hb0 : b ≠ 0 := fun h => by simp [h] at hb
  have h1 := abs_lt.1 (Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl ha))
  have h2 := abs_lt.1 (Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl hb))
  have hpi := Real.pi_pos
  have h3 : b.arg ≠ Real.pi := by linarith
  have h4 : (b⁻¹).arg = -b.arg := by rw [Complex.arg_inv, if_neg h3]
  have h5 : a.arg + (b⁻¹).arg ∈ Set.Ioc (-Real.pi) Real.pi := by
    rw [h4]; constructor <;> linarith
  have h6 := (Complex.arg_mul_eq_add_arg_iff ha0 (inv_ne_zero hb0)).2 h5
  refine ⟨?_, ?_⟩
  · rw [div_eq_mul_inv, (Complex.log_mul_eq_add_log_iff ha0 (inv_ne_zero hb0)).2 h5,
      Complex.log_inv _ h3, sub_eq_add_neg]
  · rw [div_eq_mul_inv, Complex.mem_slitPlane_iff_arg, h6, h4]
    exact ⟨by linarith, mul_ne_zero ha0 (inv_ne_zero hb0)⟩

end QOU.MathlibExt
