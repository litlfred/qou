import QOU.Transcendental.HyperbolicVolume.CentralIsometry.EqOneOfPow
import QOU.Transcendental.MathlibExt.CoveringAction.OfMulAction

/-!
# Glued ideal tetrahedra as topological spaces: `IsHyperbolicCover.deck_mem_of_lift`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.TopologicalGluing`.

Archimedean step: T3 `IsHyperbolicCover.deck_mem_of_lift`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Generators of the deck group.** Let `m : A → X` be a quotient map that lifts to a continuous `s : A → H³`. If a group
`Γ` of isometries over `X` relates `s a` and `s b` whenever `m a = m b`, then every isometry over `X` is in `Γ`. -/
theorem IsHyperbolicCover.deck_mem_of_lift {A X : Type*} [TopologicalSpace A] [TopologicalSpace X] {q : H3 → X}
    (hq : IsHyperbolicCover q) {m : A → X} (hm : Topology.IsQuotientMap m) {s : A → H3} (hs : Continuous s)
    (hqs : ∀ a, q (s a) = m a) (Γ : Subgroup (H3 ≃ᵢ H3)) (hΓ : ∀ f ∈ Γ, ∀ z, q (f z) = q z)
    (h : ∀ a b, m a = m b → ∃ f ∈ Γ, f (s a) = s b) (f : H3 ≃ᵢ H3) (hf : ∀ z, q (f z) = q z) : f ∈ Γ := by
  letI : MulAction Γ H3 :=
    { smul := fun γ p => (γ : H3 ≃ᵢ H3) p
      one_smul := fun _ => rfl
      mul_smul := fun _ _ _ => rfl }
  have hsm : ∀ (γ : Γ) (p : H3), γ • p = (γ : H3 ≃ᵢ H3) p := fun _ _ => rfl
  haveI : ContinuousConstSMul Γ H3 := ⟨fun γ => (γ : H3 ≃ᵢ H3).continuous⟩
  let π : H3 → MulAction.orbitRel.Quotient Γ H3 := Quotient.mk _
  have hπ : Topology.IsQuotientMap π := isQuotientMap_quot_mk
  have orb : ∀ x y, π x = π y ↔ ∃ g : Γ, g • x = y := fun x y => by
    rw [show π x = π y ↔ (MulAction.orbitRel Γ H3) x y from Quotient.eq, MulAction.orbitRel_apply]
    constructor
    · rintro ⟨g, hg⟩
      exact ⟨g⁻¹, by rw [← hg]; exact inv_smul_smul g y⟩
    · rintro ⟨g, rfl⟩
      exact ⟨g⁻¹, inv_smul_smul g x⟩
  have hcov : IsCoveringMap π := by
    refine IsCoveringMap.of_mulAction (G := Γ) hπ orb fun x => ?_
    obtain ⟨U, hU, hxU, hinj⟩ := hq.cov.isLocalHomeomorph.isLocallyInjective x
    exact ⟨U, hU, hxU, fun γ hγ p hp hgp => hγ (Subtype.ext (hq.eq_one_of_fixed (hΓ γ γ.2) (hinj hgp hp (hΓ γ γ.2 p))))⟩
  have hπq : ∀ x y, π x = π y → q x = q y := fun x y hxy => by
    obtain ⟨γ, rfl⟩ := (orb x y).1 hxy
    exact (hΓ γ γ.2 x).symm
  let σ : X → MulAction.orbitRel.Quotient Γ H3 := fun x => π (s (Function.surjInv hm.surjective x))
  have hσ : ∀ a, σ (m a) = π (s a) := fun a => by
    obtain ⟨γ, hγ, hγa⟩ := h _ a (Function.surjInv_eq hm.surjective (m a))
    exact (orb _ _).2 ⟨⟨γ, hγ⟩, hγa⟩
  have hσc : Continuous σ := hm.continuous_iff.2 (by
    rw [show σ ∘ m = π ∘ s from funext hσ]; exact hπ.continuous.comp hs)
  obtain ⟨a₀, -⟩ := hm.surjective (q pO)
  obtain ⟨g, ⟨hg0, hg⟩, -⟩ := hcov.existsUnique_continuousMap_lifts ⟨fun y => σ (q y), hσc.comp hq.cov.continuous⟩
    (s a₀) (s a₀) (by change _ = σ (q (s a₀)); rw [hqs, hσ])
  have hg' : ∀ y, π (g y) = σ (q y) := congrFun hg
  have hgq : ∀ y, q (g y) = q y := fun y => by
    obtain ⟨a, ha⟩ := hm.surjective (q y)
    rw [← ha, ← hqs a]
    exact hπq _ _ (by rw [hg', ← ha, hσ])
  have hgid : ∀ y, g y = y := congrFun (hq.cov.eq_of_comp_eq g.continuous continuous_id (funext hgq) (s a₀) hg0)
  have hπσ : ∀ y, π y = σ (q y) := fun y => by rw [← hg', hgid]
  have h1 : π (s a₀) = π (f (s a₀)) := by rw [hπσ, hπσ (f _), hf]
  obtain ⟨γ, hγ⟩ := (orb _ _).1 h1
  have h2 : f⁻¹ * γ = 1 := by
    refine hq.eq_one_of_fixed (p := s a₀) (fun z => ?_) ?_
    · have h3 : q (f (f⁻¹ ((γ : H3 ≃ᵢ H3) z))) = q (f⁻¹ ((γ : H3 ≃ᵢ H3) z)) := hf _
      change q (f⁻¹ ((γ : H3 ≃ᵢ H3) z)) = q z
      rw [← h3, ← hΓ γ γ.2 z]; exact congrArg q (f.apply_symm_apply _)
    · change f.symm ((γ : H3 ≃ᵢ H3) (s a₀)) = s a₀
      rw [show (γ : H3 ≃ᵢ H3) (s a₀) = f (s a₀) from hγ]; exact f.symm_apply_apply _
  rw [inv_mul_eq_one.1 h2]; exact γ.2

end QOU.HyperbolicVolume
