import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.A₂EqNegTauDivFour
import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeadingUnreachableOfLt

/-!
# `FigureEightQuarticCoefficient`, step 5 of 9: `a₄_eq_neg_v₃_div_eight`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 a₄_eq_neg_v₃_div_eight
-/

set_option autoImplicit false


namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume
open QOU.Knot.FigureEightVolume


/-- **NZ integration, order u⁴:** `−½∫ v₃u³ = −v₃u⁴/8`, so `a₄ = −v₃/8` —
and with the recognized `v₃ = −i√3/3` this IS `i·√3/24`, the E1/E1b
measured value, now derived rather than only measured. -/
theorem a₄_eq_neg_v₃_div_eight : a₄ = -v₃ / 8 := by
  unfold a₄ v₃ quarticModulus
  apply Complex.ext <;> simp
  ring

/-- The quartic-extended deformed complex volume
`𝔙(u) = 𝔙₀ + a₂u² + a₄u⁴`. -/
noncomputable def V₄₁quartic (u : ℂ) : ℂ := (VOL_4_1 : ℂ) + a₂ * u ^ 2 + a₄ * u ^ 4


end QOU.Knot.FigureEightQuarticCoefficient
