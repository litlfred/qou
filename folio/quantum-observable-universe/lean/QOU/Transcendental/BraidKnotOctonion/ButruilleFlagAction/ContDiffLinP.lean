import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.ContDiffPtQ

/-!
# The action of `SU(3)` on the flag manifold, step 9 of 15: `contDiff_linP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.contDiff_linP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem contDiff_linP (g : SU 3) (i : Fin 3) : ContDiff ℝ ∞ fun u => lin g (ptP (toC u)) i := by
  simp only [lin_apply]
  exact ((contDiff_const.mul (contDiff_ptP 0)).add (contDiff_const.mul (contDiff_ptP 1))).add
    (contDiff_const.mul (contDiff_ptP 2))

end QOU.Eightfold.ButruilleNK.Flag
