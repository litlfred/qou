import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.XiCNeZero

/-!
# The growth rate for small parameters: `continuousOn_expoC`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `continuousOn_expoC`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

theorem continuousOn_expoC : ContinuousOn (fun p : ℂ × ℂ => expoC p.1 p.2) strip := by
  have h := continuousOn_cLiTwo_exp
  refine ((continuous_fst.mul continuous_snd).continuousOn.add
    (h.comp (f := fun p : ℂ × ℂ => -p.2 - p.1) (by fun_prop) fun p hp => ?_)).sub
    (h.comp (f := fun p : ℂ × ℂ => p.2 - p.1) (by fun_prop) fun p hp => ?_)
  · have := (abs_le.1 hp.2).1
    simp only [mem_setOf_eq, Complex.sub_re, Complex.neg_re]; linarith
  · have := (abs_le.1 hp.2).2
    simp only [mem_setOf_eq, Complex.sub_re]; linarith

end MathlibExt.MurakamiYokota
