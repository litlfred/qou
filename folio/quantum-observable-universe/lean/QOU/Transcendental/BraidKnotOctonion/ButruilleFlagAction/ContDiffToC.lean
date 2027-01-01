import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.MoveEq

/-!
# The action of `SU(3)` on the flag manifold, step 6 of 15: `contDiff_toC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_toC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_toC (i : Fin 3) : ContDiff ℝ ∞ fun u => toC u i := by
  fin_cases i
  · exact (prC 0 1).contDiff
  · exact (prC 2 3).contDiff
  · exact (prC 4 5).contDiff

end QOU.Eightfold.ButruilleNK.Flag
