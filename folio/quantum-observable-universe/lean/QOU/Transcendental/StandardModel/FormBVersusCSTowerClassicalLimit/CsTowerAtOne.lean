import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.CsShiftTendstoZero

/-!
# `FormBVersusCSTowerClassicalLimit`, step 2 of 13: `csTower_at_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 csTower_at_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **The CS tower is the bare tree at `q = 1`, for every `κ` and every `T`.** -/
theorem csTower_at_one (T κ : ℝ) : csTower T κ 1 = T := by
  simp [csTower, csShift_one]

end
end QOU.AlphaEM.ClassicalLimit
