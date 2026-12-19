import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypDensityEqZero
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `HyperbolicVolumeMeasure`, step 6 of 14: `hypVolume_compl_eq_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hypVolume_compl_eq_zero
-/

set_option autoImplicit false


namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set
open scoped Pointwise

/-- **The complement of `H³` is `hypVolume`-null.**  The measure is genuinely a
measure ON the upper half-space. -/
theorem hypVolume_compl_eq_zero : hypVolume upperHalfSpaceᶜ = 0 := by
  rw [hypVolume_apply measurableSet_upperHalfSpace.compl,
    setLIntegral_eq_zero_iff measurableSet_upperHalfSpace.compl measurable_hypDensity]
  filter_upwards with p hp using hypDensity_eq_zero hp

/-! ### H2 — dilation invariance

**This is what earns the measure its name.**  `dx dy dz / z³` is not
distinguished among densities by anything above; what makes it *hyperbolic* is
that it is invariant under the isometries of `H³`.  Dilation is the substantive
one: Lebesgue scales by `λ³`, the density `1/z³` by `1/λ³`, and the two cancel
EXACTLY.  Nothing about the exponent `3` is chosen for convenience -- it is
forced by `finrank ℝ (Fin 3 → ℝ) = 3`, which is precisely why the Prod carrier
could not host this proof. -/


end QOU.Archimedean.HyperbolicVolume
