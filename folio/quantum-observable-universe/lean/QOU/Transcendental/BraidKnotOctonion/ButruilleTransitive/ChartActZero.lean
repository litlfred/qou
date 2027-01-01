import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartProdRight

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 17 of 31: `chartAct_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chartAct_zero`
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

omit [NormedSpace ℝ V] [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem chartAct_zero (x : M) :
    ∀ᶠ u in 𝓝 (chartAt E6 x x), chartAct (V := V) G x (0, u) = u := by
  filter_upwards [(chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x)] with u hu
  rw [chartAct, unitChart_zero, one_smul, (chartAt E6 x).right_inv hu]

end QOU.Eightfold.ButruilleNK
