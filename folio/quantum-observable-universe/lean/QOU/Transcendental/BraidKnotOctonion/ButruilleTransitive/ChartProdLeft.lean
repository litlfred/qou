import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.FieldChartActCenter

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 15 of 31: `chartProd_left`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chartProd_left`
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

omit [NormedSpace ℝ V] [IsManifold 𝓘(ℝ, V) ∞ G] in
theorem chartProd_left (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] :
    ∀ᶠ h in 𝓝 (0 : V), chartProd G (0, h) = h := by
  have h1 : ∀ᶠ h in 𝓝 (0 : V), chartAt V (1 : G) 1 + h ∈ (chartAt V (1 : G)).target :=
    (continuous_const.add continuous_id).continuousAt.eventually (by
      change ∀ᶠ y in 𝓝 (chartAt V (1 : G) 1 + 0), _
      rw [add_zero]
      exact (chartAt V (1 : G)).open_target.mem_nhds (mem_chart_target V 1))
  filter_upwards [h1] with h hh
  rw [chartProd, unitChart_zero, one_mul, unitChart, (chartAt V (1 : G)).right_inv hh,
    add_sub_cancel_left]

end QOU.Eightfold.ButruilleNK
