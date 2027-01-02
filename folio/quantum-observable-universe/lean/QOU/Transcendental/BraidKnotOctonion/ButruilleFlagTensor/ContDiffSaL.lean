import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffBeL

/-!
# The invariant tensors of the flag manifold, step 14 of 31: `contDiff_saL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_saL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_saL : ContDiff ℝ ∞ saL :=
  contDiff_const.sub (contDiff_csmul (contDiff_eeC 0) contDiff_beL)

end QOU.Eightfold.ButruilleNK.Flag
