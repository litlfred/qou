import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffToC

/-!
# The action of `SU(3)` on the flag manifold, step 7 of 15: `contDiff_ptP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_ptP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_ptP (i : Fin 3) : ContDiff ℝ ∞ fun u => ptP (toC u) i := by
  fin_cases i
  · exact contDiff_const
  · exact contDiff_toC 0
  · exact contDiff_toC 1

end QOU.Eightfold.ButruilleNK.Flag
