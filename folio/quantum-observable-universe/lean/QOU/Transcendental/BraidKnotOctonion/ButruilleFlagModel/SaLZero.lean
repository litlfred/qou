import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.BeLZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 14 of 34: `saL_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.saL_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem saL_zero (v : E6) : saL 0 v = toC v 0 := by
  change prC 0 1 v - eeC 0 0 * beL 0 v = _
  rw [eeC_zero]; simp [toC]

end QOU.Eightfold.ButruilleNK.Flag
