import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.ReGlift

/-!
# The gnomonic chart of `S³ = SU(2)`, step 8 of 19: `im_glift`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.im_glift`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

theorem im_glift (u : V3) : im (glift u) = gfac u • u := im_mk _ _ _

end QOU.Eightfold.ButruilleNK.SU2
