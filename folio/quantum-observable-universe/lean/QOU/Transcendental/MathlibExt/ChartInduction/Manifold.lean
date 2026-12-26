import Mathlib.Geometry.Manifold.WhitneyEmbedding
import QOU.Transcendental.MathlibExt.ChartInduction.Embedded
import Mathlib.Geometry.Manifold.Instances.Real

/-!
# Induction over chart-convex open sets of a compact manifold

For a compact Hausdorff smooth manifold `Y` (without boundary, of any finite dimension): a property of
open sets that holds for `∅`, passes from `A`, `B`, `A ∩ B` to `A ∪ B`, and holds near each `y` for the
open sets that are convex in the chart at `y`, holds for `Y` (`chart_induction`). No triangulation is
used. The manifold is embedded in a Euclidean space (`exists_embedding_euclidean_of_compact`).

Archimedean step: T3 chart_induction
-/

set_option autoImplicit false

namespace MathlibExt.ChartInduction

open Set Topology Manifold
open scoped ContDiff

/-- **Induction over chart-convex open sets of a compact manifold.** -/
theorem chart_induction {Y E : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [ChartedSpace E Y]
    [IsManifold 𝓘(ℝ, E) ∞ Y] {Q : Set Y → Prop}
    (h0 : Q ∅) (hglue : ∀ A B, IsOpen A → IsOpen B → Q A → Q B → Q (A ∩ B) → Q (A ∪ B))
    (hQ : ∀ y : Y, ∃ U ∈ 𝓝 y, ∀ W ⊆ U, IsOpen W → W.Nonempty → W ⊆ (chartAt E y).source →
      Convex ℝ (chartAt E y '' W) → Q W) : Q univ := by
  obtain ⟨n, e, he, hemb, hinj⟩ := exists_embedding_euclidean_of_compact (I := 𝓘(ℝ, E)) (M := Y)
  refine chart_induction_of_embedding hemb.isEmbedding (fun y => chartAt E y)
    (fun y => mem_chart_source E y) (fun y => ?_) (fun y => ?_) h0 hglue hQ
  · have h := (contMDiffAt_iff.1 (he y)).2
    simp only [mfld_simps, contDiffWithinAt_univ] at h
    exact h.of_le (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  · have hd : MDifferentiableAt 𝓘(ℝ, E) (𝓡 n) e y := (he y).mdifferentiableAt (by simp)
    have h := hinj y
    rw [hd.mfderiv] at h
    simp only [writtenInExtChartAt, mfld_simps, fderivWithin_univ] at h
    exact h

end MathlibExt.ChartInduction
