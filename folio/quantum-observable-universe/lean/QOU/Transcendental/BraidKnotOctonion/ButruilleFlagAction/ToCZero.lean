import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffAtMoveC

/-!
# The action of `SU(3)` on the flag manifold, step 14 of 15: `toC_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_zero`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem toC_zero : toC 0 = 0 := map_zero toCL

end QOU.Eightfold.ButruilleNK.Flag
