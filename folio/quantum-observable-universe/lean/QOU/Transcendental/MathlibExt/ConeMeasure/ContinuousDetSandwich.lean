import QOU.Transcendental.MathlibExt.ConeMeasure.EventuallySandwichMem

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 6 of 11: `continuous_det_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.continuous_det_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

omit [CompleteSpace A] [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] in
/-- The determinant of `x ↦ g x g*` depends continuously on `g`. -/
theorem continuous_det_sandwich : Continuous fun g : Aˣ =>
    |LinearMap.det (sandwich (g : A) (star (g : A)) : Herm A →ₗ[ℝ] Herm A)| := by
  have h₃ : ContDiffOn ℝ ∞ (fun x : A => sandwich x (star x)) univ :=
    contDiffOn_sandwich contDiffOn_id (starL' ℝ : A ≃L[ℝ] A).contDiff.contDiffOn
  exact (ContinuousLinearMap.continuous_det.comp
    ((continuousOn_univ.1 h₃.continuousOn).comp Units.continuous_val)).abs

end MathlibExt.HermitianSquares
