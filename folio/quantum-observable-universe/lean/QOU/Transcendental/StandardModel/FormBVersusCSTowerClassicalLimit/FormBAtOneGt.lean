import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.ZeroModePos

/-!
# `FormBVersusCSTowerClassicalLimit`, step 6 of 13: `formB_at_one_gt`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 formB_at_one_gt
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **Every positive Form-B coupling at `q = 1` has `1/α > T + 2/(3π)`**, for
    every Schwinger coefficient `c`. -/
theorem formB_at_one_gt (T c α : ℝ) (hα : 0 < α) (h : IsFormB T c 1 α) :
    T + zeroMode < 1 / α := by
  rw [isFormB_one_iff] at h
  rw [h]
  have : 0 < α / (4 * Real.pi) := by have := Real.pi_pos; positivity
  linarith

end
end QOU.AlphaEM.ClassicalLimit
