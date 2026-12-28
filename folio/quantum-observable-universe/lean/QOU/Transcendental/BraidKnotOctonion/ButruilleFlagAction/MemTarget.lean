import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ChartMSymm

/-!
# The action of `SU(3)` on the flag manifold, step 3 of 15: `mem_target`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.mem_target`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem mem_target (u : E6) : u ∈ chartM.target := Set.mem_univ u

end QOU.Eightfold.ButruilleNK.Flag
