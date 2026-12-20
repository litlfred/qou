import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.V41ZeroRe

/-!
# `FigureEightComplexVolume`, step 3 of 13: `V₄₁_zero_im`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

theorem V₄₁_zero_im : (V₄₁ 0).im = 0 := by
  rw [V₄₁_zero]; simp

end QOU.Knot.FigureEightComplexVolume
