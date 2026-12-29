import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.EndoAtInvariant

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold, step 27 of 31: `metricAt_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.metricAt_symm`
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

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem metricAt_symm (S : NKStructure M) (x : M) (u v w : E6) :
    metricAt S x u v w = metricAt S x u w v := S.g_symm _ _ _

end QOU.Eightfold.ButruilleNK
