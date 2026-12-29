/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge

With `T x = tanh (x / 2)` the coefficient `(1 + sinh h / sinh x) * √(T x / T (x + 2h))` is `1 + O(h² + h² / x²)`.
-/

namespace QOU.TaylorWoodward

noncomputable section

/-- `tanh (x / 2)` -/
def halfTanh (x : ℝ) : ℝ := Real.sinh (x / 2) / Real.cosh (x / 2)

/-- the outer coefficient -/
def edgeRatio (x h : ℝ) : ℝ := (1 + Real.sinh h / Real.sinh x) * √(halfTanh x / halfTanh (x + 2 * h))

theorem halfTanh_pos {x : ℝ} (hx : 0 < x) : 0 < halfTanh x :=
  div_pos (Real.sinh_pos_iff.2 (by linarith)) (Real.cosh_pos _)

end

end QOU.TaylorWoodward
