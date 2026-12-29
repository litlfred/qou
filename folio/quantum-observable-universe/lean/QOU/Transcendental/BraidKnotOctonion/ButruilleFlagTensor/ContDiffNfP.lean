import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffLenQ

/-!
# The invariant tensors of the flag manifold, step 6 of 31: `contDiff_nfP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_nfP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_nfP : ContDiff ℝ ∞ nfP := contDiff_lenP.inv fun u => (lenP_pos (toC u)).ne'

end QOU.Eightfold.ButruilleNK.Flag
