import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.A₄EqNegV₃DivEight
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 6 of 9: `V₄₁quartic_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 V₄₁quartic_zero
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


@[simp] theorem V₄₁quartic_zero : V₄₁quartic 0 = (VOL_4_1 : ℂ) := by
  simp [V₄₁quartic]


end QOU.Knot.FigureEightQuarticCoefficient
