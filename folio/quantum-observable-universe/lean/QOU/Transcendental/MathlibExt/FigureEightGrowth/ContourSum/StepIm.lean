import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.StepRe

/-!
# The sum as a contour integral: `step_im`

A step of `ContourSum`.

Archimedean step: T3 step_im
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem step_im (u : ℝ) (N : ℕ) : (xiOf u / N).im = 2 * Real.pi / N := by
  rw [← Complex.ofReal_natCast, Complex.div_ofReal_im, xiOf_im]

end MathlibExt.FigureEightGrowth
