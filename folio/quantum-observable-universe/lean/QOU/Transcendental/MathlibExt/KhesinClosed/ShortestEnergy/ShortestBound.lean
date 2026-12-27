import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ChartMetricNonneg

/-!
# Shortest geodesics have the smallest energy in a chart: `Shortest.bound`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 Shortest.bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {c : ℝ → M} {x y : M}
variable [IsManifold I ∞ M] [T2Space M]

/-- The velocity is bounded. -/
lemma Shortest.bound (hG : IsMetric G) (h : Shortest G c x y) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) :
    ∃ B : ℝ, ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖deriv (fun t => k (c t)) t‖ ≤ B := by
  have hw := (chart_regular hk h.path.2.2 h0 h1 hs).1
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  obtain ⟨m, hm, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hx).continuous
    (fun z v hv => chartMetric_pos hG hk z v hv) D
  refine ⟨√((curveLength G c).toReal ^ 2 / m), ?_⟩
  filter_upwards [h.energy hk h0 h1 hs hG] with t h2 ht
  refine Real.le_sqrt_of_sq_le ?_
  rw [le_div_iff₀ hm, ← h2 ht, mul_comm]
  exact hlow _ _ (hD t (Ioc_subset_Icc_self ht))

end

end MathlibExt.KhesinClosed
