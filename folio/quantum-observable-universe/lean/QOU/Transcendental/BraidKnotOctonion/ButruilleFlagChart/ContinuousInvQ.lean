import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousInvP

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 14 of 16: `continuous_invQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_invQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_invQ : Continuous fun x : C3 => (invQ x : ℂ) := by
  refine Complex.continuous_ofReal.comp ((Real.continuous_sqrt.comp ?_).inv₀ fun x =>
    (Real.sqrt_pos.mpr (lenQ_pos x)).ne')
  exact ((Complex.continuous_normSq.comp (continuous_ptQ 0)).add
    (Complex.continuous_normSq.comp (continuous_coord 2))).add continuous_const

end QOU.Eightfold.ButruilleNK.Flag
