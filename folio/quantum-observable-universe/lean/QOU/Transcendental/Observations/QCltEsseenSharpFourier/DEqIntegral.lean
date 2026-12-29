import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Measure.CharacteristicFunction.Basic
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `QCltEsseenSharpFourier`, step 1 of 5: `D_eq_integral`

Split from `QOU.Transcendental.Observations.QCltEsseenSharpFourier` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 D_eq_integral
-/

namespace QOU.Observations.QCltEsseenSharpFourier

open MeasureTheory ProbabilityTheory Real Complex Set

/-- `𝟙[y ≤ z] − 𝟙[0 ≤ z]`. -/
noncomputable def ee (y z : ℝ) : ℝ := (Iic z).indicator 1 y - (Ici 0).indicator 1 z

/-- `D_μ(z) = μ(−∞, z] − 𝟙[0 ≤ z]`. -/
noncomputable def D (μ : Measure ℝ) (z : ℝ) : ℝ := μ.real (Iic z) - (Ici 0).indicator 1 z
variable {μ : Measure ℝ}

theorem D_eq_integral [IsProbabilityMeasure μ] (z : ℝ) : D μ z = ∫ y, ee y z ∂μ := by
  simp only [ee]
  rw [integral_sub (f := (Iic z).indicator (1 : ℝ → ℝ))
      ((integrable_const (1 : ℝ)).indicator measurableSet_Iic) (integrable_const _),
    integral_indicator_one measurableSet_Iic, integral_const, D]
  simp
end QOU.Observations.QCltEsseenSharpFourier
