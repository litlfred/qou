import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ContinuousEntry

/-!
# The gnomonic chart of `S³ = SU(2)`, step 2 of 19: `continuous_re`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_re`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem continuous_re : Continuous re := Complex.continuous_re.comp (continuous_entry 0 0)

end QOU.Eightfold.ButruilleNK.SU2
