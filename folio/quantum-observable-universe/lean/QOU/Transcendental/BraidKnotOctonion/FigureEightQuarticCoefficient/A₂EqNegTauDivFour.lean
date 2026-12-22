import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.A₄Im
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 4 of 9: `a₂_eq_neg_tau_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 a₂_eq_neg_tau_div_four
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


/-- **NZ integration, order u²:** `𝔙 = 𝔙₀ − ½∫v` integrates `τ·u` to
`−τu²/4`, so `a₂ = −τ/4` — and the file's `a₂ = i√3/4` is exactly that. -/
theorem a₂_eq_neg_tau_div_four : a₂ = -tau / 4 := by
  unfold a₂ tau cuspModulus
  apply Complex.ext <;> simp


end QOU.Knot.FigureEightQuarticCoefficient
