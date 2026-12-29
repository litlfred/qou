import QOU.Transcendental.MassTheory.CrewPartialTheta.Median

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0: `factor_ray`

A step of `LimitAtZero`.

Archimedean step: T2 factor_ray
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem factor_ray {w : ℂ} (β y : ℝ) :
    w * exp (-(y + β * I)) = ((‖w‖ * Real.exp (-y) : ℝ) : ℂ) * exp ((w.arg - β : ℝ) * I) := by
  conv_lhs => rw [← norm_mul_exp_arg_mul_I w]
  rw [neg_add, exp_add, ofReal_sub, sub_mul, sub_eq_add_neg, exp_add, ofReal_mul, ofReal_exp]
  push_cast; ring

end MathlibExt.PartialTheta
