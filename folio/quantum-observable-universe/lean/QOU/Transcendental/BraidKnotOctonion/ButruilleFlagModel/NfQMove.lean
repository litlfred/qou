import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfPMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 6 of 34: `nfQ_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.nfQ_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem nfQ_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) :
    nfQ (charted.move g u) = nfQ u * Complex.normSq (den2 g u) :=
  inv_of_mul ((Complex.normSq_pos.mpr h2).ne') (lenQ_move g h0 h2)

end QOU.Eightfold.ButruilleNK.Flag
