import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The bounds of a window

The inequality `|log p - y| < δ` as bounds for `p`.

Archimedean step: T2 `exp_lt_of_mem`
-/

set_option autoImplicit false

namespace Tauberian

open Real

theorem exp_lt_of_mem {δ y : ℝ} {p : ℕ} (h : |Real.log p - y| < δ) (hp : 0 < p) :
    Real.exp (y - δ) < p ∧ (p : ℝ) < Real.exp (y + δ) := by
  have h0 : (0 : ℝ) < p := by exact_mod_cast hp
  rw [← Real.exp_log h0, Real.exp_lt_exp, Real.exp_lt_exp]
  have := abs_lt.1 h
  constructor <;> linarith

end Tauberian
