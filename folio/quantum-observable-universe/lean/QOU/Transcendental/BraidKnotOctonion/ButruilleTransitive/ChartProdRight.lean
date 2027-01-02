import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartProdLeft

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 16 of 31: `chartProd_right`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chartProd_right`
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

omit [NormedSpace ℝ V] in
theorem chartProd_right (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] :
    ∀ᶠ h in 𝓝 (0 : V), chartProd G (h, 0) = h := by
  filter_upwards [chartProd_left (V := V) G] with h hh
  rw [chartProd, unitChart_zero, one_mul] at hh
  rw [chartProd, unitChart_zero, mul_one, hh]

end QOU.Eightfold.ButruilleNK
