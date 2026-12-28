import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.OfCToC

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 3 of 16: `toC_ofC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_ofC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem toC_ofC (x : C3) : toC (ofC x) = x := by
  refine funext3 ?_ ?_ ?_ <;> rfl

end QOU.Eightfold.ButruilleNK.Flag
