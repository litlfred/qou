import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffCpxE

/-!
# The invariant tensors of the flag manifold, step 23 of 31: `toC_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem toC_move (u : E6) : toC (charted.move g u) = moveC g u := by
  rw [show charted.move g u = ofC (moveC g u) from move_eq g u, toC_ofC]

end QOU.Eightfold.ButruilleNK.Flag
