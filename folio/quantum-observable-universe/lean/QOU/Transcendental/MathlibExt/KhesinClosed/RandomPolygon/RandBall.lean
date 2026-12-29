import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.PolApart

/-!
# Random polygons: `rand_ball`

One step towards `Net.mean_dbl_edge`; see `RandomPolygon.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section

/-- The laws of the vertices are at most a constant times the volume. -/
lemma rand_ball [MeasurableSpace M] [BorelSpace M] {ν : Measure M} {K : ℕ} (x : Fin K → M) (δ : ℝ)
    (j : Fin K) : ∀ (k : OpenPartialHomeomorph M R3) (r : ℝ),
    Metric.ball (x j) δ ⊆ chartCBall k r →
      Rand ν k r (∑ j, (ν (Metric.ball (x j) δ))⁻¹) (ν[|Metric.ball (x j) δ]) := fun k r h => by
  have hm : MeasurableSet (Metric.ball (x j) δ) := Metric.isOpen_ball.measurableSet
  refine ⟨fun A hA => ?_, ?_⟩
  · rw [cond_apply hm]
    exact mul_le_mul' (Finset.single_le_sum (f := fun j => (ν (Metric.ball (x j) δ))⁻¹)
      (fun _ _ => zero_le _) (Finset.mem_univ j)) (measure_mono inter_subset_right)
  · filter_upwards [ae_cond_mem hm] with y hy using h hy

end

end

end MathlibExt.KhesinClosed
