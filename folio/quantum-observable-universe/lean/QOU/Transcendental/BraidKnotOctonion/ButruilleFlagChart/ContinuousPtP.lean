import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousCoord

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 11 of 16: `continuous_ptP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_ptP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_ptP (i : Fin 3) : Continuous fun x : C3 => ptP x i := by
  fin_cases i
  · exact continuous_const
  · exact continuous_coord 0
  · exact continuous_coord 1

end QOU.Eightfold.ButruilleNK.Flag
