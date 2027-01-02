import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntAdd

/-!
# The residue theorem on a rectangle: `rectInt_congr`

A step of `RectangleResidues`.

Archimedean step: T3 rectInt_congr
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

theorem rectInt_congr {f g : ℂ → ℂ} {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d)
    (h : EqOn f g (rectFrame a b c d)) : rectInt f a b c d = rectInt g a b c d := by
  unfold rectInt
  congr 1
  · congr 1
    · congr 1 <;>
      · refine intervalIntegral.integral_congr fun x hx => h ?_
        rw [uIcc_of_le hab] at hx; simp [rectFrame, hx.1, hx.2, hab, hcd]
    · congr 1
      refine intervalIntegral.integral_congr fun x hx => h ?_
      rw [uIcc_of_le hcd] at hx; simp [rectFrame, hx.1, hx.2, hab, hcd]
  · congr 1
    refine intervalIntegral.integral_congr fun x hx => h ?_
    rw [uIcc_of_le hcd] at hx; simp [rectFrame, hx.1, hx.2, hab, hcd]

end MathlibExt.FigureEightGrowth
