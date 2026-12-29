import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfQZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 12 of 34: `eeC_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.eeC_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem eeC_zero : eeC 0 = ![0, 1, 0] := by
  rw [eeC, nfP_zero, nfQ_zero, toC_zero]
  refine funext3 ?_ ?_ ?_
  · rw [ee_0]; simp
  · rw [ee_1]; simp
  · rw [ee_2]; simp

end QOU.Eightfold.ButruilleNK.Flag
