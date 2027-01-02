import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ContinuousPtQ

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 13 of 16: `continuous_invP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_invP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_invP : Continuous fun x : C3 => (invP x : ℂ) := by
  refine Complex.continuous_ofReal.comp ((Real.continuous_sqrt.comp ?_).inv₀ fun x =>
    (Real.sqrt_pos.mpr (lenP_pos x)).ne')
  exact (continuous_const.add (Complex.continuous_normSq.comp (continuous_coord 0))).add
    (Complex.continuous_normSq.comp (continuous_coord 1))

end QOU.Eightfold.ButruilleNK.Flag
