import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected.IsOpenChartBall

/-!
# Closed one-forms on a simply connected manifold are exact: `exists_ball_target`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `exists_ball_target`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma exists_ball_target (x₀ : M) : ∃ r > 0,
    Metric.ball (extChartAt I x₀ x₀) r ∩ range I ⊆ (extChartAt I x₀).target := by
  obtain ⟨r, hr, h⟩ := Metric.mem_nhdsWithin_iff.1 (extChartAt_target_mem_nhdsWithin (I := I) x₀)
  exact ⟨r, hr, h⟩

end

end MathlibExt.HelicityManifold
