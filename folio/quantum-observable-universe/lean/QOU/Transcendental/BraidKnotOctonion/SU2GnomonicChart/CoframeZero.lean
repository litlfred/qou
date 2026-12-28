import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContDiffCoframe

/-!
# The gnomonic chart of `S³ = SU(2)`, step 18 of 19: `coframe_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.coframe_zero`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem coframe_zero : coframe 0 = ContinuousLinearMap.id ℝ V3 := by
  simp [coframe]

end QOU.Eightfold.ButruilleNK.SU2
