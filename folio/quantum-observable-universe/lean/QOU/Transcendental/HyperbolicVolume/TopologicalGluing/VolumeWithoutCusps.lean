import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsCuspNbhds
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsCusps
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.VolumeOriented

/-!
# The volume of a representation, with the cusps defined by a triangulation

Let `Γ` act freely on `Y`, and let `Y` cover a connected oriented 3-manifold `M` with the orbits of `Γ` as fibres. Give `M` two
ideal triangulations. Nothing is assumed about the ends of `M`. The cusps are the components of the part of `Y` that lies over
the ends of the tetrahedra of the first triangulation, where a barycentric coordinate is greater than `1/2` (`ends`). The
tetrahedra of both triangulations lift to `Y`, each end of a lift lies at one cusp, and the volumes of a representation of `Γ`
that the two triangulations give are in the ratio of their degrees. They are equal if both have the orientation of `M`.

**Why.** The components are cusp neighbourhoods (`exists_cuspNbhds`), the ends of the tetrahedra of both triangulations
lie at them (`exists_lifts_cusps`), and then the sums agree (`mul_sum_iVol_eq`).

Archimedean step: T3 exists_cusps_mul_sum_iVol_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains MathlibExt.FundamentalClass
open scoped Pointwise

/-- **Two ideal triangulations of any oriented 3-manifold compute the same volume of a representation** (Francaviglia). -/
theorem exists_cusps_mul_sum_iVol_eq {Γ Y M : Type} [Group Γ] [TopologicalSpace Y]
    [MulAction Γ Y] [ContinuousConstSMul Γ Y] [LocallyConnectedSpace Y]
    (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) [TopologicalSpace M] [T2Space M] [ConnectedSpace M]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (hE : Module.finrank ℝ E = 3) (hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    (o : Orientation ℤ M 2) {q : C(Y, M)} (hc : IsCoveringMap q) (hs : Function.Surjective q)
    (hq : ∀ y y', q y = q y' ↔ ∃ γ : Γ, γ • y = y')
    {n : ℕ} {G : Gluing n} (hG : G.WellFormed) (f : GluedSimplices G ≃ₜ M) {i : Fin n} {δ : ℤ} (hδ : HasDegree o f i δ)
    {n' : ℕ} {G' : Gluing n'} (hG' : G'.WellFormed) (f' : GluedSimplices G' ≃ₜ M) {i' : Fin n'} {δ' : ℤ}
    (hδ' : HasDegree o f' i' δ') :
    ∃ S : SubMulAction Γ (Set Y),
      (∀ C, C ∈ S ↔ ∃ y ∈ ends (f.symm ∘ q), C = connectedComponentIn (ends (f.symm ∘ q)) y) ∧
      CuspNbhds Γ (fun C : S => (C : Set Y)) ∧
      ∃ (s : Fin n → IdealSimplex → Y) (c : Fin n → Fin 4 → S) (s' : Fin n' → IdealSimplex → Y) (c' : Fin n' → Fin 4 → S),
        ((∀ i, Continuous (s i)) ∧ (∀ i x, q (s i x) = f (Quot.mk _ (i, x))) ∧
          ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s i x ∈ (c i v : Set Y)) ∧
        ((∀ i, Continuous (s' i)) ∧ (∀ i x, q (s' i x) = f' (Quot.mk _ (i, x))) ∧
          ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → s' i x ∈ (c' i v : Set Y)) ∧
        ∀ (φ : Γ → SL2) (pt₁ pt₂ : S → Option ℂ), (∀ γ c, pt₁ (γ • c) = smulB (φ γ) (pt₁ c)) →
          (∀ γ c, pt₂ (γ • c) = smulB (φ γ) (pt₂ c)) → (δ' : ℝ) * ∑ i, iVol (pt₁ ∘ c i) = δ * ∑ j, iVol (pt₂ ∘ c' j) := by
  have key : ∀ {m : ℕ} {G₁ : Gluing m} (g : GluedSimplices G₁ ≃ₜ M),
      IsCoveringMap ((g.symm : C(M, GluedSimplices G₁)).comp q) ∧
      Function.Surjective ((g.symm : C(M, GluedSimplices G₁)).comp q) ∧
      ∀ y y', (g.symm : C(M, GluedSimplices G₁)).comp q y = (g.symm : C(M, GluedSimplices G₁)).comp q y' ↔ ∃ γ : Γ, γ • y = y' :=
    fun {_ _} g => ⟨g.symm.comp_isCoveringMap hc, g.symm.surjective.comp hs, fun y y' => g.symm.injective.eq_iff.trans (hq y y')⟩
  obtain ⟨h1, h2, h3⟩ := key f
  obtain ⟨h1', h2', h3'⟩ := key f'
  obtain ⟨S, hS, h⟩ := exists_cuspNbhds hG h1 h2 h3
  obtain ⟨s, c, a1, a2, a3⟩ := exists_lifts_cusps h hG h1 h2 h3
  obtain ⟨s', c', a1', a2', a3'⟩ := exists_lifts_cusps h hG' h1' h2' h3'
  have a4 : ∀ i x, q (s i x) = f (Quot.mk _ (i, x)) := fun i x => (f.symm_apply_eq).1 (a2 i x)
  have a4' : ∀ i x, q (s' i x) = f' (Quot.mk _ (i, x)) := fun i x => (f'.symm_apply_eq).1 (a2' i x)
  exact ⟨S, hS, h, s, c, s', c', ⟨a1, a4, a3⟩, ⟨a1', a4', a3'⟩, fun φ pt₁ pt₂ b₁ b₂ =>
    mul_sum_iVol_eq h hfree hE hloc o hc hs hq hG f hδ a1 a4 a3 hG' f' hδ' a1' a4' a3' φ b₁ b₂⟩

end QOU.HyperbolicVolume.TopologicalGluing
