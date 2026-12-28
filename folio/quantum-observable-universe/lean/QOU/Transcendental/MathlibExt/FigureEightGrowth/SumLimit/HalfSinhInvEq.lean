import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.KernelAxisRe

/-!
# The limit of the sum: `halfSinhInv_eq`

A step of `SumLimit`.

Archimedean step: T3 halfSinhInv_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- the constant `1/(2 sinh (u/2))` -/
noncomputable def halfSinhInv (u : ℝ) : ℂ := exp (-(u / 2)) / (1 - exp (-u))

theorem halfSinhInv_eq (hu : 0 < u) : halfSinhInv u = 1 / (2 * sinh (u / 2)) := by
  have h1 := one_sub_exp_ne hu
  have e : (1 - exp (-u) : ℂ) = exp (-(u / 2)) * (2 * sinh (u / 2)) := by
    rw [Complex.sinh, mul_div_cancel₀ _ (two_ne_zero), mul_sub, ← Complex.exp_add,
        ← Complex.exp_add]
    congr 1
    · rw [neg_add_cancel, Complex.exp_zero]
    · congr 1; ring
  rw [halfSinhInv, e]
  have := exp_ne_zero (-(u / 2 : ℂ))
  rw [e] at h1
  have := right_ne_zero_of_mul h1
  field_simp

end MathlibExt.FigureEightGrowth
