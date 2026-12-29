import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfQEq

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 3 of 34: `lenP_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.lenP_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem lenP_move (h0 : den0 g u ≠ 0) :
    lenP (toC (charted.move g u)) * Complex.normSq (den0 g u) = lenP (toC u) := by
  refine norm_smul_lin (p := lin g (ptP (toC u))) (inv_mul_cancel₀ h0) ?_ ?_
  · rw [lin_self, lenP_eq]
  · rw [lenP_eq, toC_move, moveC, ptP_act (inv_mul_cancel₀ h0)]

end QOU.Eightfold.ButruilleNK.Flag
