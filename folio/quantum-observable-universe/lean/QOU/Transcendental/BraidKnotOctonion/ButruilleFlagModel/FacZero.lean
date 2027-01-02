import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.TcLZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 16 of 34: `fac_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.fac_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem fac_zero : facA 0 = 1 ∧ facB 0 = 1 ∧ facC 0 = 1 := by
  have h3 : lenP (toC 0) = 1 := by simp [toC_zero, lenP]
  have h4 : lenQ (toC 0) = 1 := by simp [toC_zero, lenQ]
  rw [facA, facB, facC, nfP_zero, nfQ_zero, h3, h4]; norm_num

end QOU.Eightfold.ButruilleNK.Flag
