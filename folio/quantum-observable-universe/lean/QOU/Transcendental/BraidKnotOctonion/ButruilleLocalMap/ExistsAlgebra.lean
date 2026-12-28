import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartHom
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.OfPairs
import QOU.Transcendental.MathlibExt.InvariantFrames.ExistsLie
import QOU.Transcendental.MathlibExt.InvariantFrames.Horizontal

/-!
# The Lie algebra of infinitesimal automorphisms of a homogeneous nearly Kähler 6-manifold

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_algebra`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open MathlibExt.InvariantFrames

/-- **The Lie algebra of infinitesimal automorphisms of a homogeneous nearly Kähler 6-manifold.** It
is the algebra of the unit frame at a point `x`, and its projection to the tangent space is onto. -/
theorem exists_algebra {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M}
    (hS : ∀ x y : M, ∃ φ : M ≃ₜ M, IsNKAut S φ ∧ φ x = y) (x : M) :
    ∃ Γ, Geometry (chartAt E6 x).target (metricAt S x) (endoAt S x) Γ ∧
      ∃ (𝔤 : Type) (_ : LieRing 𝔤) (_ : LieAlgebra ℝ 𝔤) (_ : FiniteDimensional ℝ 𝔤)
        (j : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)), IsAlgebraMap S x Γ j ∧ Function.Injective j ∧
          Function.Surjective fun a => (j a).1 := by
  obtain ⟨Γ, G⟩ := exists_chartGeometry S x
  have hom := chart_homogeneous hS x
  have h₀ : ((chartAt E6 x x, ContinuousLinearMap.id ℝ E6) : E6 × (E6 →L[ℝ] E6)) ∈
      frames (chartAt E6 x).target := ⟨mem_chart_target E6 x, ContinuousLinearEquiv.refl ℝ E6, rfl⟩
  obtain ⟨𝔤, i1, i2, i3, j, h1, h2, h3⟩ := (G.frameSystem hom).exists_lie h₀
  refine ⟨Γ, G, 𝔤, i1, i2, i3, j, ⟨fun a => ?_, h3⟩, h1, fun v => ?_⟩
  · have : j a ∈ LinearMap.range j := ⟨a, rfl⟩
    rwa [h2] at this
  · obtain ⟨A, hA⟩ := G.exists_horizontal hom h₀ v
    rw [← h2] at hA
    obtain ⟨a, ha⟩ := hA
    exact ⟨a, congrArg Prod.fst ha⟩

end QOU.Eightfold.ButruilleNK
