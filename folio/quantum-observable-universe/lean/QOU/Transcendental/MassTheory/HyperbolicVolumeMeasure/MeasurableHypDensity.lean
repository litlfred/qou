import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 2 of 14: `measurable_hypDensity`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 measurable_hypDensity
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

theorem measurable_hypDensity : Measurable hypDensity := by
  unfold hypDensity
  exact ENNReal.measurable_ofReal.comp
    (measurable_const.div ((measurable_pi_apply 2).pow_const 3))

/-- **The hyperbolic volume measure** `dV = dx dy dz / z³` on the upper
half-space model.

The name records the intent; the JUSTIFICATION that this is the hyperbolic
volume is the invariance package H2 (`qou-5gai`), not proved here. -/
noncomputable def hypVolume : Measure (Fin 3 → ℝ) :=
  volume.withDensity hypDensity


end QOU.Archimedean.HyperbolicVolume
