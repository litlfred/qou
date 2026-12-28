import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffPtP

/-!
# The action of `SU(3)` on the flag manifold, step 8 of 15: `contDiff_ptQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_ptQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_ptQ (i : Fin 3) : ContDiff ℝ ∞ fun u => ptQ (toC u) i := by
  fin_cases i
  · exact ((contDiff_toC 0).mul (contDiff_toC 2)).sub (contDiff_toC 1)
  · exact (contDiff_toC 2).neg
  · exact contDiff_const

end QOU.Eightfold.ButruilleNK.Flag
