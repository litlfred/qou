import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.LintegralFour

/-!
# The mean error for orbits that are closed by shortest geodesics: `lintegral_range_le`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

lemma lintegral_range_le {X : Type*} [MeasurableSpace X] {P : Measure X} (n : ℕ)
    (f : ℕ → X → ℝ≥0∞) (C : ℝ≥0∞) (hm : ∀ i, Measurable (f i)) (hi : ∀ i, ∫⁻ x, f i x ∂P ≤ C) :
    (Measurable fun x => ∑ i ∈ Finset.range n, f i x) ∧
      ∫⁻ x, ∑ i ∈ Finset.range n, f i x ∂P ≤ n * C := by
  refine ⟨Finset.measurable_sum _ fun i _ => hm i, ?_⟩
  rw [lintegral_finset_sum _ fun i _ => hm i]
  exact (Finset.sum_le_sum fun i _ => hi i).trans (by simp)

end

end MathlibExt.KhesinClosed
