import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypDensityPos
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 5 of 14: `hypDensity_eq_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypDensity_eq_zero
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- The density vanishes off the upper half-space, so `hypVolume` is supported
on `H³` with no cutoff needed. -/
theorem hypDensity_eq_zero {p : Fin 3 → ℝ} (hp : p ∉ upperHalfSpace) : hypDensity p = 0 := by
  have hz : p 2 ≤ 0 := not_lt.mp hp
  unfold hypDensity
  rw [ENNReal.ofReal_eq_zero]
  rcases lt_or_eq_of_le hz with h | h
  · have h3 : Odd 3 := ⟨1, by norm_num⟩
    have hcube : p 2 ^ 3 < 0 := h3.pow_neg h
    exact le_of_lt (div_neg_of_pos_of_neg one_pos hcube)
  · rw [h]; norm_num


end QOU.Archimedean.HyperbolicVolume
