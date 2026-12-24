import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.V₄₁quarticZero
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 7 of 9: `V₄₁quartic_eq_V₄₁_add`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 V₄₁quartic_eq_V₄₁_add
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


/-- The quartic extension agrees with the order-u² model up to the `a₄u⁴`
term. -/
theorem V₄₁quartic_eq_V₄₁_add (u : ℂ) :
    V₄₁quartic u = V₄₁ u + a₄ * u ^ 4 := by
  unfold V₄₁quartic V₄₁
  ring


end QOU.Knot.FigureEightQuarticCoefficient
