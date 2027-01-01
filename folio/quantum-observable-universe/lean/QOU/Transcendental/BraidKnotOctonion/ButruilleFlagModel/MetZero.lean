import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.FacZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 17 of 34: `met_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.met_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem met_zero (v w : E6) : metE T 0 v w = T.x * (toC v 0 * star (toC w 0)).re +
    T.y * (toC v 1 * star (toC w 1)).re + T.z * (toC v 2 * star (toC w 2)).re := by
  rw [met_apply, fac_zero.1, fac_zero.2.1, fac_zero.2.2]
  simp only [saL_zero, beL_zero, tcL_zero, mul_one]

end QOU.Eightfold.ButruilleNK.Flag
