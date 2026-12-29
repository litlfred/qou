/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# The first Taylor polynomial of `e^{−x}`

Archimedean step: T3 `abs_one_sub_sub_exp_neg_le`
-/

set_option autoImplicit false

namespace MathlibExt

/-- `|1 − x − e^{−x}| ≤ x²/2` for `x ≥ 0`. -/
theorem abs_one_sub_sub_exp_neg_le {x : ℝ} (hx : 0 ≤ x) : |1 - x - Real.exp (-x)| ≤ x ^ 2 / 2 := by
  have h1 : 1 - x ≤ Real.exp (-x) := by linarith [Real.add_one_le_exp (-x)]
  have h2 := Real.quadratic_le_exp_of_nonneg hx
  have h3 : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have h4 : Real.exp (-x) ≤ 1 - x + x ^ 2 / 2 := by
    have h5 : 0 < Real.exp (-x) := Real.exp_pos _
    have h6 : 0 < 1 - x + x ^ 2 / 2 := by nlinarith [sq_nonneg (x - 1)]
    have h7 : Real.exp (-x) * (1 + x + x ^ 2 / 2) ≤ 1 := by
      exact (mul_le_mul_of_nonneg_left h2 h5.le).trans h3.le
    have h8 : 0 < 1 + x + x ^ 2 / 2 := by positivity
    refine le_of_mul_le_mul_right (h7.trans ?_) h8
    nlinarith [sq_nonneg (x ^ 2)]
  rw [abs_le]; constructor <;> linarith

end MathlibExt
