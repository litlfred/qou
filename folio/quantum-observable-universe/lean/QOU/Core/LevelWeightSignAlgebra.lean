import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.LevelWeightSign`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.LevelWeightSign`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Transcendental.MassTheory.LevelWeightSign

/-- The level pole term `−j/(q − 1)`. -/
noncomputable def levelPole (j q : ℝ) : ℝ := -j / (q - 1)

/-- **For `j ≤ 0` the level pole is nonnegative on `q > 1`.** -/
theorem levelPole_nonneg {j q : ℝ} (hj : j ≤ 0) (hq : 1 < q) : 0 ≤ levelPole j q := by
  unfold levelPole
  apply div_nonneg <;> linarith

end QOU.Transcendental.MassTheory.LevelWeightSign

