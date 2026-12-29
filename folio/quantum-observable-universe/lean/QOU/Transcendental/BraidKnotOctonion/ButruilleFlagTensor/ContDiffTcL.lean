import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.ContDiffSaL

/-!
# The invariant tensors of the flag manifold, step 15 of 31: `contDiff_tcL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_tcL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_tcL : ContDiff ℝ ∞ tcL :=
  contDiff_const.sub (contDiff_csmul (contDiff_eeC 2) contDiff_beL)

end QOU.Eightfold.ButruilleNK.Flag
