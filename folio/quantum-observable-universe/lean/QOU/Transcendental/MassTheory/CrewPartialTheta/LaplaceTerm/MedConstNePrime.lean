import QOU.Transcendental.MassTheory.CrewPartialTheta.LaplaceTerm.MedConstEq

/-!
# Resurgence of partial theta series: one term of the Laplace integral: `medConst_ne'`

A step of `LaplaceTerm`.

Archimedean step: T2 medConst_ne'
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem medConst_ne' : medConst (-3 / 2) ≠ 0 := by
  rw [medConst_eq]
  have : (4 * Real.sqrt 2 * π : ℂ) ≠ 0 := by
    have : (0 : ℝ) < 4 * Real.sqrt 2 * π := by positivity
    exact_mod_cast this.ne'
  exact mul_ne_zero (neg_ne_zero.2 this) (exp_ne_zero _)

end MathlibExt.PartialTheta
