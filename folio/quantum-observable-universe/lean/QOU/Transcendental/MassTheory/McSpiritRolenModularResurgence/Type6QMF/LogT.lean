import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.DblSubDblNeg

/-!
# The Type-6 function is a holomorphic quantum modular form: `log_t`

A step of `Type6QMF`.

Archimedean step: T2 log_t
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

/-- The period function of the divisor series, on `ℂ ∖ (-∞, 0]`. -/
noncomputable def psi (z : ℂ) : ℂ :=
  -8 * dbl (I / z) / (-2 * π * I * z) -
    4 * (Real.eulerMascheroniConstant - (Real.log (2 * π) + log z - π / 2 * I)) /
      (-2 * π * I * z) - 1 / z

theorem log_t {z : ℂ} (hz : 0 < z.im) :
    log (-2 * π * I * z) = Real.log (2 * π) + log z - π / 2 * I := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have h2 : (0 : ℝ) < 2 * π := by positivity
  have h1 : exp (Real.log (2 * π) + log z - π / 2 * I) = -2 * π * I * z := by
    rw [exp_sub, exp_add, ← ofReal_exp, Real.exp_log h2, exp_log hz0, exp_pi_div_two_mul_I]
    push_cast; rw [div_I]; ring
  have h3 : (Real.log (2 * π) + log z - π / 2 * I : ℂ).im = z.arg - π / 2 := by
    simp [log_im]
  have h4 : 0 ≤ z.arg := arg_nonneg_iff.2 hz.le
  have h5 := arg_le_pi z
  rw [← h1, log_exp] <;> rw [h3] <;> linarith [Real.pi_pos]

end QOU.MassTheory.McSpiritRolenModularResurgence
