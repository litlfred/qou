import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.MetricAtCenter

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 24 of 31: `endoAt_center`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.endoAt_center`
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

theorem endoAt_center (S : NKStructure M) (x : M) (v : E6) :
    endoAt S x (chartAt E6 x x) v = S.J x v := by
  change (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm (chartAt E6 x x)) :
    E6 →L[ℝ] E6) (S.J ((chartAt E6 x).symm (chartAt E6 x x)) (dChartSymm x (chartAt E6 x x) v)) = _
  rw [(chartAt E6 x).left_inv (mem_chart_source E6 x), dChartSymm_center,
    (hasMFDerivAt_chartAt x).mfderiv]
  rfl

end QOU.Eightfold.ButruilleNK
