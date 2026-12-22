import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The skein weight ratio is `tanh (ln q)`

Archimedean step: skein_weight_ratio_eq_tanh_log (the ratio read through the real logarithm)
-/

set_option autoImplicit false

namespace QOU.Braiding

/-- For `q > 0` the ratio of the antisymmetric to the symmetric skein weight is `tanh (ln q)`. -/
theorem skein_weight_ratio_eq_tanh_log {q : ℝ} (hq : 0 < q) :
    (q - q⁻¹) / (q + q⁻¹) = Real.tanh (Real.log q) := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, Real.exp_neg, Real.exp_log hq,
    div_div_div_cancel_right₀ two_ne_zero]

end QOU.Braiding
