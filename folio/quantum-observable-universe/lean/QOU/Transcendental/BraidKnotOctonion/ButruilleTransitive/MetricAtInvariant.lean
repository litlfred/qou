import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.EndoAtCenter

/-!
# Step 25 of 31: `metricAt_invariant`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.metricAt_invariant`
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

include hact haut in
/-- The action preserves the metric in the chart. -/
theorem metricAt_invariant (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), ∀ v w,
    metricAt S x (chartAct G x p) (fderiv ℝ (chartAct (V := V) G x) p (0, v))
      (fderiv ℝ (chartAct (V := V) G x) p (0, w)) = metricAt S x p.2 v w := by
  filter_upwards [eventually_chart hact x] with p ⟨h1, h2, h3⟩ v w
  rw [fderiv_chartAct_snd h1 h2 h3 (haut _).1, fderiv_chartAct_snd h1 h2 h3 (haut _).1]
  set y := (unitChart p.1 : G) • (chartAt E6 x).symm p.2 with hy
  change S.g ((chartAt E6 x).symm (chartAt E6 x y)) (dChartSymm x (chartAt E6 x y) _)
    (dChartSymm x (chartAt E6 x y) _) = _
  rw [(chartAt E6 x).left_inv h2]
  exact (congrArg₂ (fun a b : E6 => (S.g y : E6 →L[ℝ] E6 →L[ℝ] ℝ) a b)
    (dChartSymm_mfderiv h2 _) (dChartSymm_mfderiv h2 _)).trans ((haut (unitChart p.1)).2.1 _ _ _)

end QOU.Eightfold.ButruilleNK
