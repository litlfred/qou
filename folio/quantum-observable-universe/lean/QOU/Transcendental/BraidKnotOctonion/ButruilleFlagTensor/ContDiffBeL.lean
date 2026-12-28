import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffCsmul

/-!
# The invariant tensors of the flag manifold, step 13 of 31: `contDiff_beL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_beL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_beL : ContDiff ℝ ∞ beL :=
  contDiff_const.sub (contDiff_csmul (contDiff_toC 2) contDiff_const)

end QOU.Eightfold.ButruilleNK.Flag
