import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.ExistsGoodLegs

/-!
# The mean linking number of long orbits: `ae_floor`

One step towards `exists_unit_limit`; see `UnitLimit.lean`.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

lemma ae_floor : ∀ᵐ t : ℝ, (⌊t⌋₊ : ℝ) ≠ t := by
  have h1 : (range (Nat.cast : ℕ → ℝ)).Countable := countable_range _
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 (h1.measure_zero volume)] with t ht h
  exact ht ⟨_, h⟩

end

end MathlibExt.KhesinClosed
