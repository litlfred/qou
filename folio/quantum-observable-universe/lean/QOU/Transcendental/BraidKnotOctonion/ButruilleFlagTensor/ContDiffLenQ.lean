import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffLenP

/-!
# The invariant tensors of the flag manifold, step 5 of 31: `contDiff_lenQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_lenQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_lenQ : ContDiff ℝ ∞ fun u => lenQ (toC u) :=
  ((contDiff_normSq (contDiff_ptQ 0)).add (contDiff_normSq (contDiff_toC 2))).add contDiff_const

end QOU.Eightfold.ButruilleNK.Flag
