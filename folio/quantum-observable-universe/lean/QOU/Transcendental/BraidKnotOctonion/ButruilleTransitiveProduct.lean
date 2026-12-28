import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitiveSpan

/-!
# Transitive groups of dimension at most 7 contain a local copy of `S³ × S³`

Let a Lie group `G` act transitively on a strict nearly Kähler 6-manifold by automorphisms. If `G`
has dimension at most `7`, then its Lie algebra contains a copy of `𝔰𝔬(3) ⊕ 𝔰𝔬(3)` whose vector
fields are a basis of the tangent space at a point (`exists_so3_prod_of_finrank_le_seven`). So the
manifold is near this point the group `S³ × S³`. This is the case of Butruille's list that
`lieAlgebra_of_transitive_action` leaves open.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_so3_prod_of_finrank_le_seven`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open MathlibExt.LocalAction MathlibExt.ThreeSymmetric MathlibExt.ThreeSymmetric.So3

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]
  [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]
  {S : NKStructure M} {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

/-- **Dimension at most `7`: the manifold is locally `S³ × S³`.** -/
theorem exists_so3_prod_of_finrank_le_seven [T2Space M] [ConnectedSpace M]
    [SecondCountableTopology G]
    (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
    (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)
    (haut : ∀ h : G, IsNKMap S S fun y => h • y) (htr : ∀ x y : M, ∃ g : G, g • x = y)
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) (h7 : Module.finrank ℝ L ≤ 7) :
    ∃ (x : M) (ψ : So3 ℝ × So3 ℝ →ₗ[ℝ] L), (∀ X Y, ⁅ψ X, ψ Y⁆ = ψ (prodLie ℝ X Y)) ∧
      Function.Bijective fun X => actionField G x (e (ψ X)) := by
  have hsur := surjective_actionField (V := V) (G := G) (M := M) hmul hact htr
  obtain ⟨x, ι, Λ, h, -⟩ := exists_isNearlyKahlerPair hmul hact haut hsur heff e he
  have h6 : Module.finrank ℝ E6 = 6 := by simp
  have hs : Function.Surjective ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap) :=
    (hsur x).comp e.surjective
  have hd := LinearMap.finrank_range_add_finrank_ker
    ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap)
  rw [LinearMap.range_eq_top.2 hs, finrank_top, h6] at hd
  obtain ⟨s, h3⟩ := exists_sq_eq_three
  rcases h.classification h6 ((pow_two s).trans h3) with ⟨-, ι', φ, k1, k2, k3, -⟩ | k | k | k | k
  · refine ⟨x, ι' ∘ₗ φ.symm.toLinearMap, fun X Y => ?_, ?_⟩
    · change ⁅ι' (φ.symm X), ι' (φ.symm Y)⁆ = ι' (φ.symm (prodLie ℝ X Y))
      rw [k2]
      congr 1
      rw [φ.eq_symm_apply, k3, φ.apply_symm_apply, φ.apply_symm_apply]
    · have : (fun X => actionField G x (e ((ι' ∘ₗ φ.symm.toLinearMap) X))) = φ.symm :=
        funext fun X => k1 (φ.symm X)
      rw [this]
      exact φ.symm.bijective
  all_goals omega

end QOU.Eightfold.ButruilleNK
