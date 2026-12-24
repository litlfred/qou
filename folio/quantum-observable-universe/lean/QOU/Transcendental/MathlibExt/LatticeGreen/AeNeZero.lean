import Mathlib.Analysis.Fourier.AddCircleMulti
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# Points of the circle are null

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 ae_ne_zero
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

/-- The circle `ℝ/ℤ` has total volume `1`. -/
scoped instance : IsProbabilityMeasure (volume : Measure UnitAddCircle) :=
  ⟨by simp [AddCircle.measure_univ]⟩

/-- Almost every point of the circle is nonzero. -/
theorem ae_ne_zero : ∀ᵐ u ∂(MeasureTheory.volume : Measure UnitAddCircle), u ≠ 0 := by
  rw [← (UnitAddCircle.measurePreserving_mk (-1 / 2)).map_eq]
  refine (ae_map_iff (AddCircle.measurable_mk').aemeasurable
    (measurableSet_singleton (0 : UnitAddCircle)).compl).2 ?_
  rw [ae_restrict_iff' measurableSet_Ioc]
  have : ∀ᵐ x : ℝ, x ≠ 0 := by simp [ae_iff]
  filter_upwards [this] with x hx hI h0
  have h1 : ‖(x : UnitAddCircle)‖ = |x| :=
    (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).2 (by
      rw [abs_one, abs_le]; constructor <;> linarith [hI.1, hI.2])
  rw [h0, norm_zero] at h1
  exact hx (abs_eq_zero.1 h1.symm)

end LatticeGreen
