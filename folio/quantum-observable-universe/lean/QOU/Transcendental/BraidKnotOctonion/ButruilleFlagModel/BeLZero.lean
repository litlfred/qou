import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.EeCZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 13 of 34: `beL_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.beL_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem beL_zero (v : E6) : beL 0 v = toC v 1 := by
  rw [beL_apply, toC_zero, be]; simp

end QOU.Eightfold.ButruilleNK.Flag
