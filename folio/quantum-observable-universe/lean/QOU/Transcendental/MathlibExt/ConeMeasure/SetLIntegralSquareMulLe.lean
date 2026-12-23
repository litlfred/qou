import QOU.Transcendental.MathlibExt.ConeMeasure.SetLIntegralLeDet

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 8 of 11: `setLIntegral_square_mul_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.setLIntegral_square_mul_le`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

omit [FiniteDimensional ℝ A] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] in
/-- Right translation by an element of a compact set. -/
theorem setLIntegral_square_mul_le {W N : Set Aˣ} (hW : IsCompact W) (hN : IsCompact N) {a : Aˣ}
    (ha : a ∈ N) (ψ : Herm A → ℝ≥0∞) :
    ∫⁻ g in W, ψ (sandwich (g : A) (star (g : A)) (square a)) ∂l ≤
      ∫⁻ g in W * N, ψ (square g) ∂l := by
  rw [← lintegral_indicator hW.measurableSet, ← lintegral_indicator (hW.mul hN).measurableSet,
    ← lintegral_mul_right_eq_self ((W * N).indicator fun g => ψ (square g)) a]
  refine lintegral_mono fun g => ?_
  by_cases hg : g ∈ W
  · rw [indicator_of_mem hg, indicator_of_mem (mul_mem_mul hg ha), square_mul]
  · rw [indicator_of_notMem hg]
    exact zero_le _

end MathlibExt.HermitianSquares
