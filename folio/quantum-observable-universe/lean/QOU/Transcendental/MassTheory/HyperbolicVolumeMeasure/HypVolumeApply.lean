import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.MeasurableHypDensity
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 3 of 14: `hypVolume_apply`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVolume_apply
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

theorem hypVolume_apply {s : Set (Fin 3 → ℝ)} (hs : MeasurableSet s) :
    hypVolume s = ∫⁻ p in s, hypDensity p :=
  withDensity_apply hypDensity hs

/-! ### Non-vacuity: the density is positive exactly on `H³`, and the measure
lives there.

Without these the object could be the zero measure, or could charge the
boundary, and every later statement built on it would be meaningless. -/


end QOU.Archimedean.HyperbolicVolume
