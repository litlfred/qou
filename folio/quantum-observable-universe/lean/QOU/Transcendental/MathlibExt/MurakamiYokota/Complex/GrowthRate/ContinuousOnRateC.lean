import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.ContinuousOnExpoC

/-!
# The growth rate for small parameters: `continuousOn_rateC`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `continuousOn_rateC`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

theorem continuousOn_rateC : ContinuousOn (fun p : ℂ × ℂ => rateC p.1 p.2) strip := by
  refine Complex.continuous_re.comp_continuousOn (continuousOn_expoC.div ?_ fun p hp =>
    xiC_ne_zero hp.1)
  unfold xiC; fun_prop

end MathlibExt.MurakamiYokota
