import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.NzPoly₄₁Even

/-!
# `FigureEightComplexVolume`, step 1 of 13: `V₄₁_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- 𝔙₄₁(0) = Vol(4₁). -/
@[simp] theorem V₄₁_zero : V₄₁ 0 = (VOL_4_1 : ℂ) := by
  simp [V₄₁]

end QOU.Knot.FigureEightComplexVolume
