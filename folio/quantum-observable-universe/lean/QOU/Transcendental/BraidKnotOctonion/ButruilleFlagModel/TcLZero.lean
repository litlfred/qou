import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.SaLZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 15 of 34: `tcL_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.tcL_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem tcL_zero (v : E6) : tcL 0 v = toC v 2 := by
  change prC 4 5 v - eeC 0 2 * beL 0 v = _
  rw [eeC_zero]; simp [toC]

end QOU.Eightfold.ButruilleNK.Flag
