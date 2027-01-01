import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtInvariant

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 26 of 31: `endoAt_invariant`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.endoAt_invariant`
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
/-- The action preserves the almost complex structure in the chart. -/
theorem endoAt_invariant (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), ∀ v,
    endoAt S x (chartAct G x p) (fderiv ℝ (chartAct (V := V) G x) p (0, v)) =
      fderiv ℝ (chartAct (V := V) G x) p (0, endoAt S x p.2 v) := by
  filter_upwards [eventually_chart hact x] with p ⟨h1, h2, h3⟩ v
  rw [fderiv_chartAct_snd h1 h2 h3 (haut _).1, fderiv_chartAct_snd h1 h2 h3 (haut _).1]
  have e1 : dChartSymm x p.2 (endoAt S x p.2 v) =
      S.J ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v) := by
    have h := dChartSymm_mfderiv ((chartAt E6 x).map_target h1)
      (S.J ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v))
    rw [(chartAt E6 x).right_inv h1] at h
    exact h
  rw [e1]
  have e2 := (haut (unitChart p.1)).2.2 ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v)
  rw [e2]
  set y := (unitChart p.1 : G) • (chartAt E6 x).symm p.2 with hy
  change (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm (chartAt E6 x y)) :
    E6 →L[ℝ] E6) (S.J ((chartAt E6 x).symm (chartAt E6 x y)) (dChartSymm x (chartAt E6 x y) _)) = _
  rw [(chartAt E6 x).left_inv h2]
  exact congrArg (fun a : E6 => (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) y : E6 →L[ℝ] E6)
    ((S.J y : E6 →L[ℝ] E6) a)) (dChartSymm_mfderiv h2 _)

end QOU.Eightfold.ButruilleNK
