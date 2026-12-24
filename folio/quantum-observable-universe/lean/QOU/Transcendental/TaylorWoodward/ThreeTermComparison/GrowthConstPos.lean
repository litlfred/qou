/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ThreeTermStability
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.Order.BigOperators.Group.Finset

set_option autoImplicit false

/-!
# ThreeTermComparison: `growthConst_pos`
-/

namespace MathlibExt.ThreeTerm

/-- the constant of the comparison -/
noncomputable def growthConst (κ C : ℝ) : ℝ :=
  (√(1 - κ))⁻¹ * (Real.exp (C / (1 - κ) * C + 10 * (√(1 - κ))⁻¹ * C) * (2 * (1 + 3 * C)))

theorem growthConst_pos {κ C : ℝ} (hκ : κ < 1) (hC : 0 ≤ C) : 0 < growthConst κ C :=
  mul_pos (inv_pos.2 (Real.sqrt_pos.2 (by linarith))) (by positivity)

end MathlibExt.ThreeTerm
