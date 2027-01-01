import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartPair
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OfPairs

/-!
# A transitive algebra of infinitesimal automorphisms is a nearly Kähler pair

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsAlgebraMap.exists_pair`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open MathlibExt.InvariantFrames MathlibExt.ThreeSymmetric MathlibExt.LocalAction

/-- The projection of a Lie algebra of infinitesimal automorphisms to the tangent space. -/
def projTangent {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤]
    (j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)) : 𝔤 →ₗ[ℝ] E6 := LinearMap.fst ℝ E6 (E6 →L[ℝ] E6) ∘ₗ j

/-- **A transitive algebra of infinitesimal automorphisms is a nearly Kähler pair.** -/
theorem IsAlgebraMap.exists_pair {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M} {x : M} (hx : S.nablaJ x ≠ 0)
    {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ)
    {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [FiniteDimensional ℝ 𝔤]
    {j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap S x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1) :
    ∃ (ι : E6 →ₗ[ℝ] 𝔤) (Λ : E6 →ₗ[ℝ] Module.End ℝ E6),
      IsNearlyKahlerPair (formMap (S.g x)) (endoMap (S.J x)) Λ ι (projTangent j) :=
  exists_chartPair hx G (u₀ := (chartAt E6 x x, ContinuousLinearMap.id ℝ E6)) rfl
    ⟨mem_chart_target E6 x, ContinuousLinearEquiv.refl ℝ E6, rfl⟩ j hj.mem hj.lie inj sur

end QOU.Eightfold.ButruilleNK
