import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffLinP

/-!
# The action of `SU(3)` on the flag manifold, step 10 of 15: `contDiff_linQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_linQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_linQ (g : SU 3) (i : Fin 3) : ContDiff ℝ ∞ fun u => lin' g (ptQ (toC u)) i := by
  simp only [lin'_apply]
  exact ((contDiff_const.mul (contDiff_ptQ 0)).add (contDiff_const.mul (contDiff_ptQ 1))).add
    (contDiff_const.mul (contDiff_ptQ 2))

end QOU.Eightfold.ButruilleNK.Flag
