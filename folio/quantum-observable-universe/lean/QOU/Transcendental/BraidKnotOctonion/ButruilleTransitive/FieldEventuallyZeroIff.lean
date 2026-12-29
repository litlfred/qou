import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtSymm

/-!
# Step 28 of 31: `field_eventually_zero_iff`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.field_eventually_zero_iff`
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

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)

include hact in
/-- The vector field in the chart vanishes near the centre if and only if it vanishes near `x`. -/
theorem field_eventually_zero_iff (x : M) (a : V) :
    (∀ᶠ u in 𝓝 (chartAt E6 x x), field (chartAct G x) a u = 0) ↔
      ∀ᶠ y in 𝓝 x, actionField G y a = 0 := by
  have ti : Tendsto (fun u : E6 => ((0, u) : V × E6)) (𝓝 (chartAt E6 x x))
      (𝓝 (0, chartAt E6 x x)) := (continuous_const.prodMk continuous_id).tendsto _
  have h1 := ti.eventually (eventually_chart (V := V) (G := G) hact x)
  have c1 : Tendsto (chartAt E6 x) (𝓝 x) (𝓝 (chartAt E6 x x)) :=
    (chartAt E6 x).continuousAt (mem_chart_source E6 x)
  constructor
  · intro h
    filter_upwards [c1.eventually (h.and h1),
      (chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x)] with y ⟨k1, k2⟩ k3
    rw [field_chartAct hact k2.1 k2.2.2, (chartAt E6 x).left_inv k3] at k1
    have := dChartSymm_mfderiv k3 (actionField G y a)
    rw [← this, k1, map_zero]
  · intro h
    have c2 := (chartAt E6 x).tendsto_symm (mem_chart_source E6 x)
    filter_upwards [c2.eventually h, h1] with u k1 k2
    rw [field_chartAct hact k2.1 k2.2.2, k1]
    exact (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) : E6 →L[ℝ] E6).map_zero

end QOU.Eightfold.ButruilleNK
