import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# `ConfGeneric`, step 1 of 9: `tieL_apply`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 tieL_apply
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}

/-- The real-linear form `z ↦ re z a − re z b`. -/
noncomputable def tieL (a b : Fin (m + 1)) : (Fin (m + 1) → ℂ) →ₗ[ℝ] ℝ :=
  reLm.comp (LinearMap.proj a) - reLm.comp (LinearMap.proj b)

lemma tieL_apply (a b : Fin (m + 1)) (z : Fin (m + 1) → ℂ) :
    tieL a b z = (z a).re - (z b).re := rfl

end KZHolonomy
