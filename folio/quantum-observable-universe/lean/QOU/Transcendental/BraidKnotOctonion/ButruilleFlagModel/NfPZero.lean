import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.CpxMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 10 of 34: `nfP_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfP_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfP_zero : nfP 0 = 1 := by simp [nfP, toC_zero, lenP]

end QOU.Eightfold.ButruilleNK.Flag
