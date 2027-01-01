import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LenPMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 4 of 34: `lenQ_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.lenQ_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem lenQ_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) :
    lenQ (toC (charted.move g u)) * Complex.normSq (den2 g u) = lenQ (toC u) := by
  have h : ptQ (moveC g u) = (den2 g u)⁻¹ • lin' g (ptQ (toC u)) :=
    ptQ_act (dot_lin g) (inv_mul_cancel₀ h0) (inv_mul_cancel₀ h2)
  refine norm_smul_lin (p := lin' g (ptQ (toC u))) (inv_mul_cancel₀ h2) ?_ ?_
  · rw [lin'_self, lenQ_eq]
  · rw [lenQ_eq, toC_move, h]

end QOU.Eightfold.ButruilleNK.Flag
