import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.LevelWeightSign`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.LevelWeightSign`
unchanged, in the same namespace, so every downstream name still resolves.
`levelPole_unbounded_below` followed in the per-theorem strangler (strangler ratchet
`transcendental-per-theorem`): it exhibits an explicit `q`, so it needs no limit either.
-/

namespace QOU.Transcendental.MassTheory.LevelWeightSign

/-- The level pole term `−j/(q − 1)`. -/
noncomputable def levelPole (j q : ℝ) : ℝ := -j / (q - 1)

/-- **For `j ≤ 0` the level pole is nonnegative on `q > 1`.** -/
theorem levelPole_nonneg {j q : ℝ} (hj : j ≤ 0) (hq : 1 < q) : 0 ≤ levelPole j q := by
  unfold levelPole
  apply div_nonneg <;> linarith

/-- **For `j > 0` the level pole is unbounded below as `q → 1⁺`.** At
`q = 1 + j/(|M| + 1 + j)` the pole is `−(|M| + 1 + j) < M`. -/
theorem levelPole_unbounded_below {j : ℝ} (hj : 0 < j) (M : ℝ) :
    ∃ q : ℝ, 1 < q ∧ q < 2 ∧ levelPole j q < M := by
  have hden : 0 < |M| + 1 + j := by positivity
  have ht0 : 0 < j / (|M| + 1 + j) := div_pos hj hden
  have ht1 : j / (|M| + 1 + j) < 1 := (div_lt_one hden).mpr (by linarith [abs_nonneg M])
  refine ⟨1 + j / (|M| + 1 + j), by linarith, by linarith, ?_⟩
  have hval : levelPole j (1 + j / (|M| + 1 + j)) = -(|M| + 1 + j) := by
    unfold levelPole
    rw [add_sub_cancel_left, neg_div, div_div_cancel₀ hj.ne']
  rw [hval]
  linarith [neg_abs_le M]

end QOU.Transcendental.MassTheory.LevelWeightSign
