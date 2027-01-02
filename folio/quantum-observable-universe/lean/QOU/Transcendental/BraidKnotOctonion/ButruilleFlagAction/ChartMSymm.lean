import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContinuousSepM

/-!
# The action of `SU(3)` on the flag manifold, step 2 of 15: `chartM_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.chartM_symm`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

instance : T2Space FlagM := T2Space.of_injective_continuous injective_sepM continuous_sepM

theorem chartM_symm (u : E6) : chartM.symm u = (sectM (toC u) : FlagM) := rfl

end QOU.Eightfold.ButruilleNK.Flag
