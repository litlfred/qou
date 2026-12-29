import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.LapType6

/-!
# The median sum of the Type-6 series: `re_dir`

A step of `Type6Median`.

Archimedean step: T2 re_dir
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem re_dir (θ : ℝ) {w : ℂ} (hw : w ≠ 0) (h : 0 < Real.cos (θ - w.arg)) :
    0 < (exp (θ * I) / w).re ∧ 0 < (w * exp (-(θ * I))).re := by
  have hwn : 0 < ‖w‖ := norm_pos_iff.2 hw
  constructor
  · have e1 : exp (θ * I) / w = ((‖w‖⁻¹ : ℝ) : ℂ) * exp ((θ - w.arg : ℝ) * I) := by
      conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
      rw [ofReal_sub, sub_mul, exp_sub]; push_cast
      field_simp
    rw [e1, re_ofReal_mul, exp_ofReal_mul_I_re]; positivity
  · have e1 : w * exp (-(θ * I)) = (‖w‖ : ℂ) * exp ((w.arg - θ : ℝ) * I) := by
      conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
      rw [mul_assoc, ← exp_add]; congr 2; push_cast; ring
    rw [e1, re_ofReal_mul, exp_ofReal_mul_I_re, ← Real.cos_neg, neg_sub]; positivity

end QOU.MassTheory.McSpiritRolenModularResurgence
