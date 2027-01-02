import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffNormSq

/-!
# The invariant tensors of the flag manifold, step 4 of 31: `contDiff_lenP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_lenP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_lenP : ContDiff ℝ ∞ fun u => lenP (toC u) :=
  (contDiff_const.add (contDiff_normSq (contDiff_toC 0))).add (contDiff_normSq (contDiff_toC 1))

end QOU.Eightfold.ButruilleNK.Flag
