import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.OfCLApply

/-!
# The action of `SU(3)` on the flag manifold, step 12 of 15: `toCL_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toCL_apply`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem toCL_apply (u : E6) : toCL u = toC u := rfl

end QOU.Eightfold.ButruilleNK.Flag
