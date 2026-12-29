import QOU.Transcendental.MathlibExt.FigureEightGrowth.ContourSum.StepIm

/-!
# The sum as a contour integral: `differentiable_qPochInf`

A step of `ContourSum`.

Archimedean step: T3 differentiable_qPochInf
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem differentiable_qPochInf {q : ℂ} (hq : ‖q‖ < 1) : Differentiable ℂ fun x => qPochInf x q :=
  MathlibExt.QGamma.differentiable_pochInf hq

end MathlibExt.FigureEightGrowth
