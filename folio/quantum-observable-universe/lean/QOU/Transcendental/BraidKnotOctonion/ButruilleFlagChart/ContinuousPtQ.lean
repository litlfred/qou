import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousPtP

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 12 of 16: `continuous_ptQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_ptQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_ptQ (i : Fin 3) : Continuous fun x : C3 => ptQ x i := by
  fin_cases i
  · exact ((continuous_coord 0).mul (continuous_coord 2)).sub (continuous_coord 1)
  · exact (continuous_coord 2).neg
  · exact continuous_const

end QOU.Eightfold.ButruilleNK.Flag
