import QOU.Transcendental.MathlibExt.FaddeevStateShift
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAddInv

/-!
# `FaddeevStateEquation`: definitions

The overview is in `FaddeevStateEquation.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory

noncomputable section

/-- The state integral on its wider strip. -/
def stateStrip (h : ℝ) (b ζ : ℂ) : ℂ := lineState h b ζ + 2 * Real.pi * deriv (stateNumer b ζ) 0

end

end Complex.Faddeev
