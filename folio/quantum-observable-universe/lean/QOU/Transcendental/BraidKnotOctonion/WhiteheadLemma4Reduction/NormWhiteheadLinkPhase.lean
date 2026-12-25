import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction

/-!
# `WhiteheadLemma4Reduction`, step 1 of 10: `norm_whiteheadLinkPhase`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_whiteheadLinkPhase
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

theorem norm_whiteheadLinkPhase (N n : ℕ) : ‖whiteheadLinkPhase N n‖ = 1 := by
  unfold whiteheadLinkPhase
  exact Complex.norm_exp_ofReal_mul_I _

end QOU.Knot.FigureEightVolume
