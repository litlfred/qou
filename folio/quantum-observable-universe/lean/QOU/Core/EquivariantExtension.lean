import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Set.Defs
import Mathlib.Tactic.Choose

/-!
# Equivariant extension from a set that is disjoint from its translates

Let a group `G` act on `P`, and let `N` be a set that is disjoint from its translates. A map `f` on `N` that agrees with an equivariant
map `d` outside a subset `K` of `N` extends to an equivariant map that is `d` outside the translates of `K`.
-/

set_option autoImplicit false

namespace QOU.Core

/-- **The equivariant extension.** -/
theorem exists_equivariant_extension {G P X : Type*} [Group G] [MulAction G P] {τ : G → X → X} (hτ : ∀ γ δ x, τ (γ * δ) x = τ γ (τ δ x))
    (hτ1 : ∀ x, τ 1 x = x) {N K : Set P} (hdis : ∀ γ : G, ∀ p ∈ N, γ • p ∈ N → γ = 1) {d f : P → X} (hd : ∀ (γ : G) p, d (γ • p) = τ γ (d p))
    (hf : ∀ p ∈ N, p ∉ K → f p = d p) :
    ∃ F : P → X, (∀ (γ : G) p, F (γ • p) = τ γ (F p)) ∧ (∀ p ∈ N, F p = f p) ∧ ∀ p, (∀ γ : G, γ • p ∉ K) → F p = d p := by
  have huniq : ∀ (γ δ : G) (p : P), γ • p ∈ N → δ • p ∈ N → γ = δ := fun γ δ p h1 h2 => by
    have h3 := hdis (δ * γ⁻¹) (γ • p) h1 (by rwa [mul_smul, inv_smul_smul])
    exact (mul_inv_eq_one.1 h3).symm
  have hinv : ∀ (γ : G) p, τ γ⁻¹ (d (γ • p)) = d p := fun γ p => by rw [← hd, inv_smul_smul]
  have hex : ∀ p : P, ∃ y : X, (∀ γ : G, γ • p ∈ N → y = τ γ⁻¹ (f (γ • p))) ∧ ((∀ γ : G, γ • p ∉ N) → y = d p) := fun p => by
    by_cases hp : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := hp
      exact ⟨τ γ⁻¹ (f (γ • p)), fun δ hδ => by rw [huniq γ δ p hγ hδ], fun h1 => (h1 γ hγ).elim⟩
    · exact ⟨d p, fun δ hδ => (hp ⟨δ, hδ⟩).elim, fun _ => rfl⟩
  choose F hF hF0 using hex
  refine ⟨F, fun γ p => ?_, fun p hp => ?_, fun p hp => ?_⟩
  · by_cases h1 : ∃ δ : G, δ • p ∈ N
    · obtain ⟨δ, hδ⟩ := h1
      have h2 : (δ * γ⁻¹) • γ • p = δ • p := by rw [mul_smul, inv_smul_smul]
      rw [hF p δ hδ, hF (γ • p) (δ * γ⁻¹) (by rwa [h2]), h2, mul_inv_rev, inv_inv, hτ]
    · rw [hF0 p fun δ hδ => h1 ⟨δ, hδ⟩, hF0 (γ • p) fun δ hδ => h1 ⟨δ * γ, by rwa [mul_smul]⟩, hd]
  · rw [hF p 1 (by rwa [one_smul]), one_smul, inv_one, hτ1]
  · by_cases h1 : ∃ γ : G, γ • p ∈ N
    · obtain ⟨γ, hγ⟩ := h1
      rw [hF p γ hγ, hf _ hγ (hp γ), hinv]
    · exact hF0 p fun γ hγ => h1 ⟨γ, hγ⟩

end QOU.Core
