import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Measure.Prod
import QOU.Transcendental.MathlibExt.FormsFromFunctions
import QOU.Transcendental.MathlibExt.SmoothVectorsDense.ContinuousOnOrbit

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 1 of 11: `square_mul`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.square_mul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

/-- The map `g ↦ g g*` from the units to the cone. -/
noncomputable def square (g : Aˣ) : Herm A := sandwich (g : A) (star (g : A)) 1

omit [CompleteSpace A] in
theorem square_mul (g h : Aˣ) : square (g * h) = sandwich (g : A) (star (g : A)) (square h) := by
  rw [square, Units.val_mul, sandwich_mul]
  rfl

end MathlibExt.HermitianSquares
