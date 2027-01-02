import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.FieldChartAct

/-!
# Step 14 of 31: `field_chartAct_center`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.field_chartAct_center`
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

include hact in
theorem field_chartAct_center (x : M) (a : V) :
    field (chartAct G x) a (chartAt E6 x x) = actionField G x a := by
  have h := field_chartAct hact (mem_chart_target E6 x)
    ((contDiffAt_chartAct hact x).differentiableAt (by simp)) a
  rw [(chartAt E6 x).left_inv (mem_chart_source E6 x), (hasMFDerivAt_chartAt x).mfderiv] at h
  exact h

end QOU.Eightfold.ButruilleNK
