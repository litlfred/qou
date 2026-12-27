import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsCuspNbhds
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsCusps
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeOfRepresentation

/-!
# The volume of a representation, from two triangulations alone

Let `Γ` act freely on `Y`, and let `Y` cover a connected 3-manifold with the orbits of `Γ` as fibres. Give the manifold two ideal
triangulations. Nothing is assumed about its ends. Then there are a set of cusps with an action of `Γ`, neighbourhoods of the
cusps in `Y`, and four cusps for each tetrahedron of either triangulation, such that both triangulations give the same volume
for every representation of `Γ`, up to one sign for the orientations.

**Why.** The first triangulation determines the cusps (`exists_cuspNbhds`), the ends of the tetrahedra of both triangulations
lie at them (`exists_lifts_cusps`), and then the sums agree (`sum_iVol_eq_triangulations`).

Archimedean step: T3 exists_cusps_sum_iVol_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains

/-- **Two ideal triangulations of any 3-manifold compute the same volume of a representation** (Francaviglia). -/
theorem exists_cusps_sum_iVol_eq {Γ Y : Type} [Group Γ] [TopologicalSpace Y] [LocallyConnectedSpace Y] [MulAction Γ Y]
    [ContinuousConstSMul Γ Y] (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1)
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) [T2Space (GluedSimplices G)] [ConnectedSpace (GluedSimplices G)]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (hE : Module.finrank ℝ E = 3)
    (hloc : ∀ x : GluedSimplices G, ∃ U : Set (GluedSimplices G), IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {p : C(Y, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y')
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) {p' : C(Y, GluedSimplices G')} (hc' : IsCoveringMap p')
    (hs' : Function.Surjective p') (hp' : ∀ y y', p' y = p' y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ (S : Type) (_ : MulAction Γ S) (B : S → Set Y) (s : Fin n → IdealSimplex → Y) (c : Fin n → Fin 4 → S)
      (s' : Fin n' → IdealSimplex → Y) (c' : Fin n' → Fin 4 → S) (ε : ℝ), CuspNbhds Γ B ∧
      ((∀ i, Continuous (s i)) ∧ (∀ i x, p (s i x) = Quot.mk _ (i, x)) ∧
        ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ B (c i v)) ∧
      ((∀ i, Continuous (s' i)) ∧ (∀ i x, p' (s' i x) = Quot.mk _ (i, x)) ∧
        ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ B (c' i v)) ∧
      (ε = 1 ∨ ε = -1) ∧ ∀ (φ : Γ → SL2) (pt₁ pt₂ : S → Option ℂ), (∀ γ c, pt₁ (γ • c) = smulB (φ γ) (pt₁ c)) →
        (∀ γ c, pt₂ (γ • c) = smulB (φ γ) (pt₂ c)) → ∑ i, iVol (pt₁ ∘ c i) = ε * ∑ j, iVol (pt₂ ∘ c' j) := by
  obtain ⟨S, _, B, h⟩ := exists_cuspNbhds hG hc hs hp
  obtain ⟨s, c, h1, h2, h3⟩ := exists_lifts_cusps h hG hc hs hp
  obtain ⟨s', c', h1', h2', h3'⟩ := exists_lifts_cusps h hG' hc' hs' hp'
  obtain ⟨ε, hε, H⟩ := sum_iVol_eq_triangulations h hfree hG hE hloc hc hs hp h1 h2 h3 hG' hc' hs' hp' h1' h2' h3'
  exact ⟨S, _, B, s, c, s', c', ε, h, ⟨h1, h2, h3⟩, ⟨h1', h2', h3'⟩, hε, H⟩

end QOU.HyperbolicVolume.TopologicalGluing
