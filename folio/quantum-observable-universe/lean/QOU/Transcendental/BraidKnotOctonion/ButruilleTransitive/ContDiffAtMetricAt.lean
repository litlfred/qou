import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartActMul

/-!
# Step 19 of 31: `contDiffAt_metricAt`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contDiffAt_metricAt`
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

/-- The metric in the chart at `x`. -/
noncomputable def metricAt (S : NKStructure M) (x : M) (u : E6) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (S.g ((chartAt E6 x).symm u)).bilinearComp (dChartSymm x u) (dChartSymm x u)

/-- The almost complex structure in the chart at `x`. -/
noncomputable def endoAt (S : NKStructure M) (x : M) (u : E6) : E6 →L[ℝ] E6 :=
  (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) : E6 →L[ℝ] E6).comp
    ((S.J ((chartAt E6 x).symm u)).comp (dChartSymm x u))

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem contDiffAt_metricAt (S : NKStructure M) (x : M) :
    ContDiffAt ℝ ∞ (metricAt S x) (chartAt E6 x x) :=
  contDiffAt_clm_of_apply fun v => contDiffAt_clm_of_apply fun w => S.g_smooth x v w

end QOU.Eightfold.ButruilleNK
