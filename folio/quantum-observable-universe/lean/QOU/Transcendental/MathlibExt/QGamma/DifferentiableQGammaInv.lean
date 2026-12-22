import QOU.Transcendental.MathlibExt.QGamma.QGammaInvShift

/-!
# `QGamma`, step 9 of 16: `differentiable_qGammaInv`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 differentiable_qGammaInv
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

theorem differentiable_qGammaInv (h0 : 0 < q) (h1 : q < 1) : Differentiable ℂ (qGammaInv q) := by
  have hq0 : (q : ℂ) ≠ 0 := ofReal_ne_zero.mpr h0.ne'
  have c : ((1 - q : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (by linarith)
  have d1 : Differentiable ℂ fun s : ℂ => ((1 - q : ℝ) : ℂ) ^ (s - 1) := fun s =>
    (differentiableAt_id.sub_const 1).const_cpow (Or.inl c)
  have d2 : Differentiable ℂ fun s : ℂ => (q : ℂ) ^ s := fun s =>
    differentiableAt_id.const_cpow (Or.inl hq0)
  exact (d1.mul ((differentiable_pochInf (norm_q_lt h0 h1)).comp d2)).div_const _

end MathlibExt.QGamma
