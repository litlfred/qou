import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartActZero

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 18 of 31: `chartAct_mul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chartAct_mul`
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

include hmul hact in
/-- The chart of the action satisfies the equation of an action. -/
theorem chartAct_mul (x : M) : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
    chartAct G x (p.1, chartAct G x (p.2, chartAt E6 x x)) =
      chartAct G x (chartProd G p, chartAt E6 x x) := by
  have h1 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart p.2 : G) • (chartAt E6 x).symm (chartAt E6 x x) ∈ (chartAt E6 x).source := by
    have := (eventually_chart (V := V) (G := G) hact x).mono fun p hp => hp.2.1
    have ti : Tendsto (fun p : V × V => ((p.2, chartAt E6 x x) : V × E6)) (𝓝 (0, 0))
        (𝓝 (0, chartAt E6 x x)) := (continuous_snd.prodMk continuous_const).tendsto (0, 0)
    exact ti.eventually this
  have h2 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart p.1 * unitChart p.2 : G) ∈ (chartAt V (1 : G)).source := by
    have c2 := (contMDiffAt_mul_unitChart hmul).continuousAt
    refine c2.eventually ?_
    simp only [unitChart_zero, one_mul]
    exact (chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1)
  filter_upwards [h1, h2] with p a b
  have h3 : (unitChart (chartProd G p) : G) = unitChart p.1 * unitChart p.2 := by
    rw [unitChart, chartProd, add_sub_cancel, (chartAt V (1 : G)).left_inv b]
  simp only [chartAct]
  rw [(chartAt E6 x).left_inv a, h3, mul_smul]

end QOU.Eightfold.ButruilleNK
