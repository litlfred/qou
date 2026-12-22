import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeSmul
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 9 of 14: `hypDensity_add_left`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypDensity_add_left
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- A translation that fixes the height leaves the density unchanged. -/
theorem hypDensity_add_left {v : Fin 3 → ℝ} (hv : v 2 = 0) (p : Fin 3 → ℝ) :
    hypDensity (v + p) = hypDensity p := by
  unfold hypDensity
  have h : (v + p) 2 = p 2 := by simp [hv]
  rw [h]


end QOU.Archimedean.HyperbolicVolume
