import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntIntegrable

/-!
# The residue theorem on a rectangle: `rectInt_add`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_add
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_add {f g : ℂ → ℂ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (hf : ContinuousOn f (rectFrame a b c d)) (hg : ContinuousOn g (rectFrame a b c d)) :
    rectInt (fun z => f z + g z) a b c d = rectInt f a b c d + rectInt g a b c d := by
  obtain ⟨f1, f2, f3, f4⟩ := rectInt_integrable hab hcd hf
  obtain ⟨g1, g2, g3, g4⟩ := rectInt_integrable hab hcd hg
  unfold rectInt
  rw [intervalIntegral.integral_add f1 g1, intervalIntegral.integral_add f2 g2,
    intervalIntegral.integral_add f3 g3, intervalIntegral.integral_add f4 g4]
  ring

end MathlibExt.FigureEightGrowth
