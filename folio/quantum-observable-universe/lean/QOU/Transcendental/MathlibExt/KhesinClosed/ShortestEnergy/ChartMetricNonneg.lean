import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ShortestEnergy

/-!
# Shortest geodesics have the smallest energy in a chart: `chartMetric_nonneg`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 chartMetric_nonneg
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

omit [IsManifold I ∞ M] [T2Space M] in
lemma chartMetric_nonneg (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (z v : R3) : 0 ≤ chartMetric G k z v v := by
  by_cases hv : v = 0
  · rw [hv]; simp
  · exact (chartMetric_pos hG hk z v hv).le

end

end MathlibExt.KhesinClosed
