import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtChartAct

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 11 of 31: `eventually_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.eventually_chart`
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
/-- Near the centre, the point and its image stay in the chart. -/
theorem eventually_chart (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6),
    p.2 ∈ (chartAt E6 x).target ∧
      (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source ∧
      DifferentiableAt ℝ (chartAct (V := V) G x) p := by
  have h1 : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), p.2 ∈ (chartAt E6 x).target :=
    continuous_snd.continuousAt.eventually
      ((chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x))
  have h2 : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6),
      (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source :=
    (contMDiffAt_moved hact x).continuousAt.eventually (by
      change ∀ᶠ y in 𝓝 ((unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x)), _
      rw [moved_center]
      exact (chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x))
  have h3 : ContDiffAt ℝ 1 (chartAct (V := V) G x) (0, chartAt E6 x x) :=
    (contDiffAt_chartAct hact x).of_le (by simp)
  filter_upwards [h1, h2, h3.eventually (by simp)] with p a b c
  exact ⟨a, b, c.differentiableAt one_ne_zero⟩

end QOU.Eightfold.ButruilleNK
