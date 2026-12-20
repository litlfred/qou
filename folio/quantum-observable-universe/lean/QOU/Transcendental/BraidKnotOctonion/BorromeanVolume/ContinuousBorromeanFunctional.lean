import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.AbsLogBorromeanTermDeviation

/-!
# `BorromeanVolume`, step 7 of 17: `continuous_borromeanFunctional`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem continuous_borromeanFunctional : Continuous borromeanFunctional := by
  have h1 : Continuous fun a : ℝ => clausen (2 * a) :=
    continuous_clausen.comp (continuous_const.mul continuous_id)
  have h2 : Continuous fun a : ℝ => clausen (4 * a - 2 * π) :=
    continuous_clausen.comp ((continuous_const.mul continuous_id).sub
      continuous_const)
  exact (continuous_const.mul h1).add h2

end QOU.Knot.FigureEightVolume
