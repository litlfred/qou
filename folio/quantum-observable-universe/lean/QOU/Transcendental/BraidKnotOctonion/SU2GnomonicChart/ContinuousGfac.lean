import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousMk

/-!
# The gnomonic chart of `S³ = SU(2)`, step 10 of 19: `continuous_gfac`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_gfac`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem continuous_gfac : Continuous gfac :=
  (Real.continuous_sqrt.comp (continuous_const.add (continuous_dot continuous_id
    continuous_id))).inv₀ fun u => (Real.sqrt_pos.mpr (by have := dot_nonneg u; simp; linarith)).ne'

end QOU.Eightfold.ButruilleNK.SU2
