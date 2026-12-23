import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import MathlibExt.UnitModulus
import QOU.Transcendental.MathlibExt.SmoothVectorsDense.ContinuousOnOrbit

/-!
# Haar measure on the units of a finite-dimensional algebra, step 1 of 6: `continuous_modulus`

The overview is in `QOU.Transcendental.MathlibExt.HaarUnits`.

Archimedean step: T3 `HaarUnits.continuous_modulus`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

/-- The measure `|det L_x|⁻¹ dx` on the units. -/
noncomputable def haar (μ : Measure A) : Measure Aˣ :=
  (μ.comap Units.val).withDensity fun g => ENNReal.ofReal (modulus ℝ g)⁻¹

omit [MeasurableSpace A] [BorelSpace A] in
theorem continuous_modulus : Continuous (modulus ℝ (A := A)) := by
  have h : Continuous fun x : A => LinearMap.det (LinearMap.mulLeft ℝ x) := by
    have h₁ : Continuous fun x : A => ContinuousLinearMap.det (ContinuousLinearMap.mul ℝ A x) :=
      ContinuousLinearMap.continuous_det.comp (ContinuousLinearMap.mul ℝ A).continuous
    exact h₁
  exact (h.comp Units.continuous_val).abs

end MathlibExt.HaarUnits
