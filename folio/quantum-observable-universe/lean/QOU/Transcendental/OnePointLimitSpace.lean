import Mathlib.MeasureTheory.Measure.Dirac.Basic
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

/-!
# A one-point limit space satisfies any "there is a space and maps such that the pushforwards converge" claim

Clause 3 of `conj:q-plancherel-asymptotic-skeleton` asks for a topological
space and maps from the partitions of `n` such that the pushforwards of the
`q`-Plancherel measures converge. With the space and the maps left free this is
satisfied by the one-point space: every pushforward of a probability measure
to `Unit` is the point mass, so the sequence of pushforwards is constant.
The clause has content only once the space and the maps are fixed.
-/

namespace QOU.Transcendental.OnePointLimitSpace

open MeasureTheory

/-- The pushforward of a probability measure to the one-point space is the point mass. -/
theorem map_unit_eq_dirac {α : Type*} [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] : μ.map (fun _ : α => ()) = Measure.dirac () := by
  rw [Measure.map_const, measure_univ, one_smul]

/-- For any sequence of probability spaces the pushforwards to the one-point
space form a constant sequence. -/
theorem pushforwards_constant {α : ℕ → Type*} [∀ n, MeasurableSpace (α n)]
    (μ : ∀ n, Measure (α n)) [∀ n, IsProbabilityMeasure (μ n)] (m n : ℕ) :
    (μ m).map (fun _ => ()) = (μ n).map (fun _ => ()) := by
  rw [map_unit_eq_dirac, map_unit_eq_dirac]

end QOU.Transcendental.OnePointLimitSpace
