import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtMetricAt

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 20 of 31: `contDiffAt_endoAt`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.contDiffAt_endoAt`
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

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem contDiffAt_endoAt (S : NKStructure M) (x : M) :
    ContDiffAt ℝ ∞ (endoAt S x) (chartAt E6 x x) :=
  contDiffAt_clm_of_apply fun v => S.J_smooth x v

end QOU.Eightfold.ButruilleNK
