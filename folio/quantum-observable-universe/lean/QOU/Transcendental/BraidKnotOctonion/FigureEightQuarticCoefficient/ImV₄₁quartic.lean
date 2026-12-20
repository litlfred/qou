import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.V₄₁quarticEven
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 9 of 9: `imV₄₁quartic`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 imV₄₁quartic
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


/-- The imaginary part through order u⁴:
`Im 𝔙 = (√3/4)(Re²u − Im²u) + (√3/24)·Re(u⁴)` — the diagonal structure of
`imV₄₁` plus the quartic correction. -/
theorem imV₄₁quartic (u : ℂ) :
    (V₄₁quartic u).im
      = cuspModulus * (u.re ^ 2 - u.im ^ 2) + quarticModulus * (u ^ 4).re := by
  rw [V₄₁quartic_eq_V₄₁_add, Complex.add_im, imV₄₁]
  congr 1
  simp [Complex.mul_im]


end QOU.Knot.FigureEightQuarticCoefficient
