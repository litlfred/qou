import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup.IntCastMulCpow

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion: `exp_flip`

A step of `CuspSetup`.

Archimedean step: T2 exp_flip
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem exp_flip {c : ℤ} (hc : c ≠ 0) (ζ : ℂ) :
    exp (invFlip (2 * Real.log |(c : ℝ)|) ζ) = -(1 / ((c : ℂ) ^ 2 * exp ζ)) := by
  have hc' : (0 : ℝ) < |(c : ℝ)| := abs_pos.2 (by exact_mod_cast hc)
  have h : exp ((2 * Real.log |(c : ℝ)| : ℝ) : ℂ) = (c : ℂ) ^ 2 := by
    rw [← ofReal_exp, two_mul, Real.exp_add, Real.exp_log hc', abs_mul_abs_self]; push_cast; ring
  rw [invFlip, exp_sub, exp_add, exp_pi_mul_I, h, exp_neg]
  have := exp_ne_zero ζ
  have hc2 : (c : ℂ) ≠ 0 := by exact_mod_cast hc
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
