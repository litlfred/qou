import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.DChartSymmCenter

/-!
# Step 22 of 31: `dChartSymm_mfderiv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.dChartSymm_mfderiv`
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

theorem dChartSymm_mfderiv {x y : M} (hy : y ∈ (chartAt E6 x).source) (v : E6) :
    dChartSymm x (chartAt E6 x y)
      ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) y : E6 →L[ℝ] E6) v) = v :=
  DFunLike.congr_fun ((mdiff_chart x).symm_comp_deriv hy) v

end QOU.Eightfold.ButruilleNK
