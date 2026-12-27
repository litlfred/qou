import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntCongr

/-!
# The residue theorem on a rectangle: `rectInt_eq_zero`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_eq_zero {f : ℂ → ℂ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (hf : DifferentiableOn ℂ f (Icc a b ×ℂ Icc c d)) : rectInt f a b c d = 0 := by
  have := Complex.integral_boundary_rect_eq_zero_of_differentiableOn f (a + c * I) (b + d * I)
    (by simpa [uIcc_of_le hab, uIcc_of_le hcd] using hf)
  simpa [rectInt] using this

end MathlibExt.FigureEightGrowth
