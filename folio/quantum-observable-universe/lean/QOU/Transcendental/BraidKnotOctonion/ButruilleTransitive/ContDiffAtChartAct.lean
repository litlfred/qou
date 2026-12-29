import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContMDiffAtMoved

/-!
# Step 10 of 31: `contDiffAt_chartAct`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contDiffAt_chartAct`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

variable (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

include hact in
theorem contDiffAt_chartAct (x : M) :
    ContDiffAt ℝ ∞ (chartAct (V := V) G x) (0, chartAt E6 x x) := by
  have h4 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 x)
      ((unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x)) := by
    rw [moved_center]
    exact contMDiffOn_chart.contMDiffAt
      ((chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x))
  exact (ContMDiffAt.comp (0, chartAt E6 x x) h4 (contMDiffAt_moved hact x)).contDiffAt

end QOU.Eightfold.ButruilleNK
