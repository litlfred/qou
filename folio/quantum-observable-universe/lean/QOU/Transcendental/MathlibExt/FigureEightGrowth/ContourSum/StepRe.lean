import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues
import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaSide
import QOU.Transcendental.MathlibExt.QGamma.DifferentiablePochInf

/-!
# The sum as a contour integral: `step_re`

A step of `ContourSum`.

Archimedean step: T3 step_re
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

/-- The integrand: the interpolation, shifted by half a step, over `1 + e^{2πi w/h}`. -/
noncomputable def sumKernel (u : ℝ) (N : ℕ) (w : ℂ) : ℂ :=
  interp u (xiOf u / N) (w - xiOf u / N / 2) * (1 + exp (2 * Real.pi * I * w / (xiOf u / N)))⁻¹

end MathlibExt.FigureEightGrowth

open Complex Filter Topology Set
open MathlibExt.QPochhammerTheta (qPochInf)

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem step_re (u : ℝ) (N : ℕ) : (xiOf u / N).re = u / N := by
  rw [← Complex.ofReal_natCast, Complex.div_ofReal_re, xiOf_re]

end MathlibExt.FigureEightGrowth
