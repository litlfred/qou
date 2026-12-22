import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41NegIff

/-!
# `FigureEightComplexVolume`, step 9 of 13: `imV₄₁_zero_on_diagonal`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **Im 𝔙₄₁ vanishes on the diagonal** `|Re u| = |Im u|` (i.e. `Re²u = Im²u`),
    not on the axes. -/
theorem imV₄₁_zero_on_diagonal {u : ℂ} (h : u.re ^ 2 = u.im ^ 2) :
    (V₄₁ u).im = 0 := by
  rw [imV₄₁, h]; ring

end QOU.Knot.FigureEightComplexVolume
