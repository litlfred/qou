import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41PosIff

/-!
# `FigureEightComplexVolume`, step 8 of 13: `imV₄₁_neg_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- `Im 𝔙₄₁(u) < 0 ↔ |Re u| < |Im u|`. -/
theorem imV₄₁_neg_iff (u : ℂ) : (V₄₁ u).im < 0 ↔ u.re ^ 2 < u.im ^ 2 := by
  rw [imV₄₁]
  constructor
  · intro h
    nlinarith [cuspModulus_pos, mul_neg_iff.mp h]
  · intro h
    have : u.re ^ 2 - u.im ^ 2 < 0 := by linarith
    exact mul_neg_of_pos_of_neg cuspModulus_pos this

end QOU.Knot.FigureEightComplexVolume
