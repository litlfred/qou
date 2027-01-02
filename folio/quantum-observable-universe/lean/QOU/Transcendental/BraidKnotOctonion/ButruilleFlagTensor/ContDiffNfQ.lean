import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffNfP

/-!
# The invariant tensors of the flag manifold, step 7 of 31: `contDiff_nfQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_nfQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_nfQ : ContDiff ℝ ∞ nfQ := contDiff_lenQ.inv fun u => (lenQ_pos (toC u)).ne'

end QOU.Eightfold.ButruilleNK.Flag
