import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LenQMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 5 of 34: `nfP_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfP_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfP_move (h0 : den0 g u ≠ 0) :
    nfP (charted.move g u) = nfP u * Complex.normSq (den0 g u) :=
  inv_of_mul ((Complex.normSq_pos.mpr h0).ne') (lenP_move g h0)

end QOU.Eightfold.ButruilleNK.Flag
