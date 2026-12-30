import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ExistsIsNearlyKahlerPair

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold

Let a Lie group `G` act on a strict nearly Kähler 6-manifold `X` by automorphisms. Let the vector
fields of its Lie algebra `L` span each tangent space, and let only `0` in `L` have the vector field
`0`. This file proves that `L` is a nearly Kähler pair (`exists_isNearlyKahlerPair`). So the
stabiliser of a point has dimension `≤ 1`, `2`, `3`, `4` or `8`, and in the last four cases `L` is
`𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂` (`lieAlgebra_of_transitive`). The group is not assumed compact.
If `G` has a countable base and acts transitively, then the vector fields span each tangent space
(`surjective_actionField` in `ButruilleTransitiveSpan`).

The proof writes the product and the action in the preferred charts and applies
`MathlibExt.LocalAction.exists_pair_of_effective_action` at a point where `∇J ≠ 0`. A vector field
of `L` that vanishes near one point vanishes on `X`, because `X` is connected and a field that
preserves the metric is determined by its value and its first derivative at a point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.lieAlgebra_of_transitive`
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

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

include hmul hact haut in
/-- **The transitive groups of automorphisms of a strict nearly Kähler 6-manifold.** The stabiliser
of a point has dimension at most `1`, or the Lie algebra is `𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂`, with
stabiliser of dimension `2`, `3`, `4`, `8`. -/
theorem lieAlgebra_of_transitive [ConnectedSpace M]
    (htrans : ∀ x : M, Function.Surjective (actionField (V := V) G x))
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    Module.finrank ℝ L ≤ 7 ∨
    (Module.finrank ℝ L = 8 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ FlagModel.Su3)) ∨
    (Module.finrank ℝ L = 9 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ Triple (So3 ℝ))) ∨
    (Module.finrank ℝ L = 10 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ TwistorModel.Sp2)) ∨
    (Module.finrank ℝ L = 14 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ MathlibExt.ThreeSymmetric.G2 ℝ ℂ)) := by
  obtain ⟨x, ι, Λ, h, -⟩ := exists_isNearlyKahlerPair hmul hact haut htrans heff e he
  have h6 : Module.finrank ℝ E6 = 6 := by simp
  have hs : Function.Surjective ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap) :=
    (htrans x).comp e.surjective
  have hd := LinearMap.finrank_range_add_finrank_ker
    ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap)
  rw [LinearMap.range_eq_top.2 hs, finrank_top, h6] at hd
  rcases h.lieAlgebra h6 with k | ⟨k, m⟩ | ⟨k, m⟩ | ⟨k, m⟩ | ⟨k, m⟩
  · exact Or.inl (by omega)
  · exact Or.inr (Or.inl ⟨by omega, m⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by omega, m⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, m⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, m⟩)))

end QOU.Eightfold.ButruilleNK
