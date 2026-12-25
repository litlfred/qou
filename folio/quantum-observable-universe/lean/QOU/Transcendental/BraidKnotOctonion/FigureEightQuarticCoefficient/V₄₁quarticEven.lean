import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.V₄₁quarticEqV₄₁Add
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 8 of 9: `V₄₁quartic_even`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 V₄₁quartic_even
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


/-- NZ evenness survives the extension: `𝔙(−u) = 𝔙(u)`. -/
theorem V₄₁quartic_even (u : ℂ) : V₄₁quartic (-u) = V₄₁quartic u := by
  unfold V₄₁quartic
  ring


end QOU.Knot.FigureEightQuarticCoefficient
