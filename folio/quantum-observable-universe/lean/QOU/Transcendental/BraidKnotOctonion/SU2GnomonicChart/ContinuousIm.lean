import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousRe

/-!
# The gnomonic chart of `S³ = SU(2)`, step 3 of 19: `continuous_im`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_im`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem continuous_im : Continuous im := by
  refine continuous_pi fun i => ?_
  fin_cases i
  exacts [Complex.continuous_im.comp (continuous_entry 0 0),
    Complex.continuous_re.comp (continuous_entry 0 1),
    Complex.continuous_im.comp (continuous_entry 0 1)]

end QOU.Eightfold.ButruilleNK.SU2
