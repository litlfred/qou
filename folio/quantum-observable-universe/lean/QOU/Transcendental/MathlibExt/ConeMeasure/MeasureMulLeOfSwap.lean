import QOU.Transcendental.MathlibExt.ConeMeasure.SetLIntegralSquareMulLe

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 9 of 11: `measure_mul_le_of_swap`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.measure_mul_le_of_swap`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

/-- An estimate of a constant by a double integral, evaluated in the other order. -/
theorem measure_mul_le_of_swap {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y] {μ : Measure X}
    {ν : Measure Y} [SFinite μ] [SFinite ν] {W : Set X} {B : Set Y} (hW : MeasurableSet W)
    (hB : MeasurableSet B) {f : X × Y → ℝ≥0∞} (hf : Measurable f) {c I : ℝ≥0∞} {D : ℝ≥0}
    (h₁ : ∀ g ∈ W, c ≤ D * ∫⁻ x in B, f (g, x) ∂ν) (h₂ : ∀ x ∈ B, ∫⁻ g in W, f (g, x) ∂μ ≤ I) :
    μ W * c ≤ D * (ν B * I) := by
  calc μ W * c = ∫⁻ _ in W, c ∂μ := by rw [setLIntegral_const, mul_comm]
    _ ≤ ∫⁻ g in W, D * (∫⁻ x in B, f (g, x) ∂ν) ∂μ := setLIntegral_mono' hW h₁
    _ = D * ∫⁻ g in W, (∫⁻ x in B, f (g, x) ∂ν) ∂μ := lintegral_const_mul' _ _ ENNReal.coe_ne_top
    _ = D * ∫⁻ x in B, (∫⁻ g in W, f (g, x) ∂μ) ∂ν := by
        rw [lintegral_lintegral_swap (f := fun g x => f (g, x)) hf.aemeasurable]
    _ ≤ D * ∫⁻ _ in B, I ∂ν := mul_le_mul_left' (setLIntegral_mono' hB h₂) _
    _ = _ := by rw [setLIntegral_const, mul_comm (ν B)]

end MathlibExt.HermitianSquares
