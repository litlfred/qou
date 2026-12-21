import QOU.Transcendental.EightEighteenHabiroSign.CosTwoPiDivFive
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Data.Real.Sqrt

/-!
# `EightEighteenHabiroSign`, step 4 of 4: `c1EightEighteen_neg_at_kashaev`

Split from `QOU.Transcendental.EightEighteenHabiroSign` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 c1EightEighteen_neg_at_kashaev
-/


namespace QOU.Knot.EightEighteen

open Real


/-- **The `k = 1` Habiro coefficient of `8₁₈` is negative at every Kashaev point
`q = e^{2πi/N}` with `N ≥ 5`.** (With the computed identification of
`c1EightEighteen` as `c₁(8₁₈)`; see the module docstring.) -/
theorem c1EightEighteen_neg_at_kashaev (N : ℕ) (hN : 5 ≤ N) :
    ∃ r : ℝ, r < 0 ∧
      c1EightEighteen (Complex.exp ((2 * π / N : ℝ) * Complex.I)) = (r : ℂ) := by
  refine ⟨(2 * Real.cos (2 * π / N)) ^ 2 - 3 * (2 * Real.cos (2 * π / N)) + 1, ?_,
    c1EightEighteen_exp _⟩
  have hNpos : (0 : ℝ) < N := by exact_mod_cast lt_of_lt_of_le (by norm_num) hN
  have hN5 : (5 : ℝ) ≤ N := by exact_mod_cast hN
  have hθ0 : 0 ≤ 2 * π / N := by positivity
  have hθ5 : 2 * π / N ≤ 2 * π / 5 := by
    apply div_le_div_of_nonneg_left (by positivity) (by norm_num) hN5
  have hθπ : 2 * π / 5 ≤ π := by linarith [Real.pi_pos]
  have hcos : Real.cos (2 * π / 5) ≤ Real.cos (2 * π / N) :=
    Real.cos_le_cos_of_nonneg_of_le_pi hθ0 hθπ hθ5
  rw [cos_two_pi_div_five] at hcos
  have hs5 : 2 < Real.sqrt 5 := by
    rw [show (2 : ℝ) = Real.sqrt 4 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hs3 : Real.sqrt 5 < 3 := by
    rw [show (3 : ℝ) = Real.sqrt 9 by
      rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  have hc1 : Real.cos (2 * π / N) ≤ 1 := Real.cos_le_one _
  apply golden_quadratic_neg
  · linarith
  · linarith


end QOU.Knot.EightEighteen
