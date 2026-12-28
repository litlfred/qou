import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitiveSpan.SurjectiveActionField

/-!
# The vector fields of a transitive action span the tangent spaces

Let a Lie group `G` with a countable base act smoothly and transitively on a manifold `M`. Then the
vector fields of the action span each tangent space of `M` (`surjective_actionField`).

The orbit map `g ↦ g • x` has constant rank near `1`. If the rank were less than the dimension of
`M`, then `1` would have a compact neighbourhood `C` such that `C • x` has empty interior. Countably
many translates of `C` cover `G`, so countably many translates of `C • x` cover `M`. They are closed
and have empty interior. This contradicts Baire's theorem in a chart.

With this, `lieAlgebra_of_transitive_action` states the list of Lie algebras for each transitive
group of automorphisms of a strict nearly Kähler 6-manifold.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.lieAlgebra_of_transitive_action`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]
  [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]
  (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)
  {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

include hmul hact haut in
/-- **The transitive groups of automorphisms of a strict nearly Kähler 6-manifold.** The group `G`
has a countable base and acts transitively and almost effectively. Then `G` has dimension at most
`7`, or its Lie algebra is `𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂`. -/
theorem lieAlgebra_of_transitive_action [T2Space M] [ConnectedSpace M] [SecondCountableTopology G]
    (htr : ∀ x y : M, ∃ g : G, g • x = y)
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    Module.finrank ℝ L ≤ 7 ∨
    (Module.finrank ℝ L = 8 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ FlagModel.Su3)) ∨
    (Module.finrank ℝ L = 9 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ Triple (So3 ℝ))) ∨
    (Module.finrank ℝ L = 10 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ TwistorModel.Sp2)) ∨
    (Module.finrank ℝ L = 14 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ MathlibExt.ThreeSymmetric.G2 ℝ ℂ)) :=
  lieAlgebra_of_transitive hmul hact haut (surjective_actionField hmul hact htr) heff e he

end QOU.Eightfold.ButruilleNK
