import QOU.Transcendental.MathlibExt.HaarUnits.IsFiniteMeasureOnCompactsHaar

/-!
# Haar measure on the units of a finite-dimensional algebra, step 4 of 6: `isOpenPosMeasure_haar`

The overview is in `QOU.Transcendental.MathlibExt.HaarUnits`.

Archimedean step: T3 `HaarUnits.isOpenPosMeasure_haar`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

variable [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

omit [FiniteDimensional ℝ A] in
/-- The measure is positive on open sets. -/
theorem isOpenPosMeasure_haar : IsOpenPosMeasure (haar μ) := by
  have hv := Units.isOpenEmbedding_val (R := A)
  have h : IsOpenPosMeasure (μ.comap (Units.val : Aˣ → A)) := ⟨fun s hs hne => by
    rw [hv.measurableEmbedding.comap_apply]
    exact (hv.isOpenMap s hs).measure_ne_zero μ (hne.image _)⟩
  refine AbsolutelyContinuous.isOpenPosMeasure (withDensity_absolutelyContinuous'
    ((continuous_modulus.inv₀ fun g => (modulus_pos (R := ℝ) g).ne').measurable.ennreal_ofReal.aemeasurable)
    (Filter.Eventually.of_forall fun g => ?_))
  exact (ENNReal.ofReal_pos.2 (inv_pos.2 (modulus_pos (R := ℝ) g))).ne'

end MathlibExt.HaarUnits
