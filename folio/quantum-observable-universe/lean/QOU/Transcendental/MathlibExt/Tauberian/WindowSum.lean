import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Sums over short windows

`windowSum a δ y` is the sum of `a n / n` over the window `|log n - y| < δ`.

Archimedean step: T2 `mem_window`
-/

set_option autoImplicit false

namespace Tauberian

open Real

/-- The sum of `a n / n` over the window `|log n - y| < δ`. -/
noncomputable def windowSum (a : ℕ → ℝ) (δ y : ℝ) : ℝ :=
  ∑ n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ), a n / n

/-- The bound `n ≤ exp (y + δ)` in the definition of the window follows from `|log n - y| < δ`. -/
theorem mem_window {δ y : ℝ} {n : ℕ} (hn : n ≠ 0) :
    n ∈ (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter (fun n : ℕ => |Real.log n - y| < δ) ↔
      |Real.log n - y| < δ := by
  rw [Finset.mem_filter, and_iff_right_iff_imp, Finset.mem_range, Nat.lt_succ_iff]
  intro h
  refine Nat.le_floor ?_
  rw [← Real.exp_log (Nat.cast_pos.2 (Nat.pos_of_ne_zero hn) : (0 : ℝ) < n)]
  exact Real.exp_le_exp.2 (by have := (abs_lt.1 h).2; linarith)

end Tauberian
