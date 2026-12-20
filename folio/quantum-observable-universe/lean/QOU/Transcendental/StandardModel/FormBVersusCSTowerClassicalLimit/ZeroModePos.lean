import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.IsFormBOneIff

/-!
# `FormBVersusCSTowerClassicalLimit`, step 5 of 13: `zeroMode_pos`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 zeroMode_pos
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

theorem zeroMode_pos : 0 < zeroMode := by
  unfold zeroMode; have := Real.pi_pos; positivity

end
end QOU.AlphaEM.ClassicalLimit
