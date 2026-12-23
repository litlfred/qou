import QOU.Transcendental.MathlibExt.AveragedIntegralBound
import QOU.Transcendental.MathlibExt.ConeCohomology
import QOU.Transcendental.MathlibExt.HarmonicInvariance
import QOU.Transcendental.MathlibExt.HarmonicRepresentative

/-!
# Closed square-integrable forms are cohomologous to invariant forms, step 1 of 3: `exists_isCompact_measure_eq_one`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableComparison`.

Archimedean step: T3 `SquareIntegrableForms.exists_isCompact_measure_eq_one`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares
open scoped Topology ContDiff ENNReal NNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] [MeasurableSpace A] [BorelSpace A]
  {Γ : Type} [Group Γ]

/-- A measure and a compact set of measure `1` in the cone. -/
theorem exists_isCompact_measure_eq_one : ∃ (m : Measure (Herm A)) (K : Set (Herm A)),
    m.IsAddHaarMeasure ∧ IsCompact K ∧ K ⊆ cone A ∧ m.real K = 1 := by
  have : ProperSpace (Herm A) := FiniteDimensional.proper_real _
  let m : Measure (Herm A) := Measure.addHaar
  obtain ⟨K, hK, hK₁, hKU⟩ := exists_compact_subset (cone A).isOpen (one_mem_squares (A := A))
  have h₀ : m K ≠ 0 := (Measure.measure_pos_of_mem_nhds m (mem_interior_iff_mem_nhds.1 hK₁)).ne'
  have h₁ : m K ≠ ⊤ := hK.measure_lt_top.ne
  refine ⟨(m K)⁻¹ • m, K, Measure.IsAddHaarMeasure.smul m (ENNReal.inv_ne_zero.2 h₁)
    (ENNReal.inv_ne_top.2 h₀), hK, hKU, ?_⟩
  rw [Measure.real, Measure.smul_apply, smul_eq_mul, ENNReal.inv_mul_cancel h₀ h₁,
      ENNReal.toReal_one]

end MathlibExt.SquareIntegrableForms
