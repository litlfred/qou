import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeApply
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 4 of 14: `hypDensity_pos`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypDensity_pos
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- The density is strictly positive on the upper half-space. -/
theorem hypDensity_pos {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : 0 < hypDensity p := by
  have hz : 0 < p 2 := hp
  unfold hypDensity
  rw [ENNReal.ofReal_pos]
  positivity


end QOU.Archimedean.HyperbolicVolume
