import QOU.Transcendental.MathlibExt.HaarUnits.MapHaar

/-!
# Haar measure on the units of a finite-dimensional algebra, step 3 of 6: `isFiniteMeasureOnCompacts_haar`

The overview is in `QOU.Transcendental.MathlibExt.HaarUnits`.

Archimedean step: T3 `HaarUnits.isFiniteMeasureOnCompacts_haar`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

variable [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

instance [SecondCountableTopology A] : SecondCountableTopology Aˣ :=
  (Units.isOpenEmbedding_val (R := A)).isEmbedding.secondCountableTopology

/-- The measure is finite on compact sets. -/
theorem isFiniteMeasureOnCompacts_haar : IsFiniteMeasureOnCompacts (haar μ) := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : LocallyCompactSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyCompactSpace
  have : IsFiniteMeasureOnCompacts (μ.comap (Units.val : Aˣ → A)) :=
    IsFiniteMeasureOnCompacts.comap' μ Units.continuous_val
      (Units.isOpenEmbedding_val (R := A)).measurableEmbedding
  have : IsLocallyFiniteMeasure (haar μ) := IsLocallyFiniteMeasure.withDensity_ofReal
    (continuous_modulus.inv₀ fun g => (modulus_pos (R := ℝ) g).ne')
  infer_instance

end MathlibExt.HaarUnits
