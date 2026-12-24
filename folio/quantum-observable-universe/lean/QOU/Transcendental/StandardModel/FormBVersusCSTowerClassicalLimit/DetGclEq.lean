import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.IsFormBExistsUniqueSmall

/-!
# `FormBVersusCSTowerClassicalLimit`, step 10 of 13: `detGcl_eq`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 detGcl_eq
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

theorem detGcl_eq : detGcl = Real.pi ^ 4 * (45375 / 72900) := by
  unfold detGcl; ring

end
end QOU.AlphaEM.ClassicalLimit
