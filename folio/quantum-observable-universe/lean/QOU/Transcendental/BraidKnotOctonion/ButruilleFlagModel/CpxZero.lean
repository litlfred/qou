import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.MetZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 18 of 34: `cpx_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.cpx_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem cpx_zero (v : E6) :
    toC (cpxE T 0 v) = ![T.p * toC v 0, T.q * toC v 1, T.r * toC v 2] := by
  rw [cpx_apply, saL_zero, beL_zero, tcL_zero, eeC_zero, toC_zero]
  refine funext3 ?_ ?_ ?_ <;>
    simp only [Pi.add_apply, Pi.smul_apply, ff_0, ff_1, ff_2, gg_0, gg_1, gg_2] <;> simp

end QOU.Eightfold.ButruilleNK.Flag
