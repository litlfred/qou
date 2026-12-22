import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.FormBAtOneGt

/-!
# `FormBVersusCSTowerClassicalLimit`, step 7 of 13: `formB_ne_csTower_at_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 formB_ne_csTower_at_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **Form B and the CS tower disagree at `q = 1`, whatever `c`, `κ` and `T`.**
    A positive Form-B coupling `α` at `q = 1` never has `1/α` equal to the CS
    tower's value there. -/
theorem formB_ne_csTower_at_one (T c κ α : ℝ) (hα : 0 < α)
    (h : IsFormB T c 1 α) : 1 / α ≠ csTower T κ 1 := by
  rw [csTower_at_one]
  have := formB_at_one_gt T c α hα h
  have := zeroMode_pos
  intro heq
  linarith

end
end QOU.AlphaEM.ClassicalLimit
