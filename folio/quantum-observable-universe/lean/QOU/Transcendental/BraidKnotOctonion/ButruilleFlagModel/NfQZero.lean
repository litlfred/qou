import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfPZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 11 of 34: `nfQ_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfQ_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfQ_zero : nfQ 0 = 1 := by simp [nfQ, toC_zero, lenQ]

end QOU.Eightfold.ButruilleNK.Flag
