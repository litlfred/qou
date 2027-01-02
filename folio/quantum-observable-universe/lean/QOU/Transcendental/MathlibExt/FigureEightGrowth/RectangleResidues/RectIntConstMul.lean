import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntEqZero

/-!
# The residue theorem on a rectangle: `rectInt_const_mul`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_const_mul
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_const_mul (k : ℂ) (f : ℂ → ℂ) (a b c d : ℝ) :
    rectInt (fun z => k * f z) a b c d = k * rectInt f a b c d := by
  unfold rectInt
  simp only [intervalIntegral.integral_const_mul]
  ring

end MathlibExt.FigureEightGrowth
