/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.Module
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Kohno's lemma

`commute_sums`: let each `K α` commute with the sum of the `K β` over every plane that contains `α`. Then `∑ (∂ᵢ α / α) K α` and
`∑ (∂ⱼ α / α) K α` commute. In one plane, subtract the coefficients of one fixed root. That does not change the commutator, and
afterwards the coefficients are proportional.

`inPlane_iff_of_mem`: a plane is the plane of any two of its elements that are linearly independent.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

set_option autoImplicit false

open Finset

namespace CasimirRoots

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section kohno
variable {V S E : Type*} [DecidableEq V] [CommRing S] [Ring E]

omit [DecidableEq V] in
/-- **One plane of roots.** If the differences `L α - L γ`, `M α - M γ` are proportional, and each `K α` commutes with the sum of all
of them, then `∑ L α K α` and `∑ M α K α` commute. -/
theorem sum_lie_eq_zero {σ : S →+* E} {Q : Finset V} {K : V → E} {L M : V → S} {γ : V}
    (hL : ∀ α ∈ Q, ∀ β ∈ Q, (L α - L γ) * (M β - M γ) = (L β - L γ) * (M α - M γ))
    (hK : ∀ α ∈ Q, Commute (K α) (∑ β ∈ Q, K β)) :
    ∑ p ∈ Q ×ˢ Q, σ (L p.1 * M p.2) * ⁅K p.1, K p.2⁆ = 0 := by
  have h1 : ∀ f : V → S, ∑ p ∈ Q ×ˢ Q, σ (f p.1) * ⁅K p.1, K p.2⁆ = 0 := fun f => by
    rw [sum_product]
    refine sum_eq_zero fun α hα => ?_
    dsimp only
    rw [← mul_sum, ← lie_sum, (hK α hα).lie_eq, mul_zero]
  have h2 : ∀ f : V → S, ∑ p ∈ Q ×ˢ Q, σ (f p.2) * ⁅K p.1, K p.2⁆ = 0 := fun f => by
    rw [sum_product_right]
    refine sum_eq_zero fun α hα => ?_
    dsimp only
    rw [← mul_sum, ← sum_lie, (hK α hα).symm.lie_eq, mul_zero]
  have h3 : ∑ p ∈ Q ×ˢ Q, σ ((L p.1 - L γ) * (M p.2 - M γ)) * ⁅K p.1, K p.2⁆ = 0 := by
    refine sum_involution (fun p _ => p.swap) (fun p hp => ?_) (fun p hp h0 e => h0 ?_)
      (fun p hp => by rw [mem_product] at hp ⊢; exact hp.symm) (fun p _ => p.swap_swap)
    · rw [mem_product] at hp
      rw [Prod.fst_swap, Prod.snd_swap, hL _ hp.2 _ hp.1, ← mul_add, ← lie_skew (K p.1), neg_add_cancel, mul_zero]
    · have : p.2 = p.1 := congrArg Prod.fst e
      rw [this, lie_self, mul_zero]
  rw [← h3, ← sub_eq_zero, ← sum_sub_distrib]
  have h4 := (h1 fun α => L α * M γ).symm.trans (add_zero _).symm
  calc _ = ∑ p ∈ Q ×ˢ Q, (σ (L p.1 * M γ) * ⁅K p.1, K p.2⁆ + σ (L γ * M p.2 - L γ * M γ) * ⁅K p.1, K p.2⁆) :=
        sum_congr rfl fun p _ => by rw [← sub_mul, ← add_mul, ← map_sub, ← map_add]; congr 2; ring
    _ = 0 := by rw [sum_add_distrib, h1 fun α => L α * M γ, h2 fun β => L γ * M β - L γ * M γ, add_zero]

/-- **Kohno's lemma.** The set `P` is divided into planes: `pl α β` contains `α` and `β`, and it is the plane of any two of its
elements. If the hypotheses of `sum_lie_eq_zero` hold in every plane, `∑ L α K α` and `∑ M α K α` commute. -/
theorem commute_sums {σ : S →+* E} {P : Finset V} {K : V → E} {L M : V → S} {pl : V → V → Finset V}
    (hσ : ∀ s, ∀ α ∈ P, Commute (σ s) (K α))
    (hpl : ∀ α ∈ P, ∀ β ∈ P, α ≠ β → pl α β ⊆ P ∧ α ∈ pl α β ∧ β ∈ pl α β ∧ ∀ γ ∈ pl α β, ∀ δ ∈ pl α β, γ ≠ δ → pl γ δ = pl α β)
    (hL : ∀ α ∈ P, ∀ β ∈ P, α ≠ β → ∀ γ ∈ pl α β, ∀ δ ∈ pl α β, (L γ - L α) * (M δ - M α) = (L δ - L α) * (M γ - M α))
    (hK : ∀ α ∈ P, ∀ β ∈ P, α ≠ β → ∀ γ ∈ pl α β, Commute (K γ) (∑ δ ∈ pl α β, K δ)) :
    Commute (∑ α ∈ P, σ (L α) * K α) (∑ α ∈ P, σ (M α) * K α) := by
  have e1 : ⁅∑ α ∈ P, σ (L α) * K α, ∑ α ∈ P, σ (M α) * K α⁆ = ∑ p ∈ P ×ˢ P, σ (L p.1 * M p.2) * ⁅K p.1, K p.2⁆ := by
    rw [sum_lie, sum_product]
    refine sum_congr rfl fun α hα => ?_
    rw [lie_sum]
    refine sum_congr rfl fun β hβ => ?_
    dsimp only
    rw [Ring.lie_def, Ring.lie_def, map_mul, mul_sub]
    have a1 := (hσ (M β) α hα).eq
    have a2 := (hσ (L α) β hβ).eq
    have a3 : σ (L α) * σ (M β) = σ (M β) * σ (L α) := by rw [← map_mul, ← map_mul, mul_comm]
    congr 1
    · rw [mul_assoc, ← mul_assoc (K α), ← a1]; noncomm_ring
    · rw [mul_assoc, ← mul_assoc (K β), ← a2, a3]; noncomm_ring
  rw [commute_iff_lie_eq, e1, ← diag_union_offDiag, sum_union (disjoint_diag_offDiag P), sum_eq_zero (s := P.diag), zero_add]
  · rw [← sum_fiberwise_of_maps_to (t := P.offDiag.image fun p => pl p.1 p.2) (g := fun p => pl p.1 p.2) fun p hp => mem_image_of_mem _ hp]
    refine sum_eq_zero fun Q hQ => ?_
    obtain ⟨⟨α, β⟩, hp, rfl⟩ := mem_image.1 hQ
    obtain ⟨hα, hβ, hne⟩ := mem_offDiag.1 hp
    obtain ⟨b1, b2, b3, b4⟩ := hpl α hα β hβ hne
    have b5 := sum_lie_eq_zero (σ := σ) (hL α hα β hβ hne) (hK α hα β hβ hne)
    rw [← diag_union_offDiag, sum_union (disjoint_diag_offDiag _), sum_eq_zero (s := (pl α β).diag), zero_add] at b5
    · refine Eq.trans (sum_congr (ext fun q => ?_) fun _ _ => rfl) b5
      rw [mem_filter, mem_offDiag, mem_offDiag]
      constructor
      · rintro ⟨⟨c1, c2, c3⟩, c4⟩
        obtain ⟨-, d2, d3, -⟩ := hpl _ c1 _ c2 c3
        exact ⟨c4 ▸ d2, c4 ▸ d3, c3⟩
      · rintro ⟨c1, c2, c3⟩
        exact ⟨⟨b1 c1, b1 c2, c3⟩, b4 _ c1 _ c2 c3⟩
    · intro q hq
      rw [(mem_diag.1 hq).2, lie_self, mul_zero]
  · intro q hq
    rw [(mem_diag.1 hq).2, lie_self, mul_zero]
end kohno

section planes
variable {k V : Type*} [CommRing k] [IsDomain k] [AddCommGroup V] [Module k V]

/-- `γ` depends linearly on `α` and `β`. -/
def InPlane (k : Type*) {V : Type*} [CommRing k] [AddCommGroup V] [Module k V] (α β γ : V) : Prop :=
  ∃ r p q : k, r ≠ 0 ∧ r • γ = p • α + q • β

theorem inPlane_iff_of_mem {α β γ δ : V} (hγ : InPlane k α β γ) (hδ : InPlane k α β δ)
    (hi : ∀ m n : k, m • γ + n • δ = 0 → m = 0 ∧ n = 0) (ε : V) : InPlane k γ δ ε ↔ InPlane k α β ε := by
  obtain ⟨r, p, q, hr, h1⟩ := hγ
  obtain ⟨s, p', q', hs, h2⟩ := hδ
  constructor
  · rintro ⟨t, a, b, ht, h3⟩
    refine ⟨r * s * t, a * s * p + b * r * p', a * s * q + b * r * q', mul_ne_zero (mul_ne_zero hr hs) ht, ?_⟩
    calc (r * s * t) • ε = (r * s) • (t • ε) := mul_smul _ _ _
      _ = (a * s) • (r • γ) + (b * r) • (s • δ) := by rw [h3]; module
      _ = _ := by rw [h1, h2]; module
  · rintro ⟨t, a, b, ht, h3⟩
    have ea : (p * q' - p' * q) • α = (q' * r) • γ + (-q * s) • δ := by
      calc _ = q' • (p • α + q • β) + (-q) • (p' • α + q' • β) := by module
        _ = _ := by rw [← h1, ← h2]; module
    have eb : (p * q' - p' * q) • β = (-p' * r) • γ + (p * s) • δ := by
      calc _ = (-p') • (p • α + q • β) + p • (p' • α + q' • β) := by module
        _ = _ := by rw [← h1, ← h2]; module
    have hD : p * q' - p' * q ≠ 0 := fun h0 => by
      rw [h0, zero_smul] at ea eb
      obtain ⟨e1, e2⟩ := hi _ _ ea.symm
      obtain ⟨e3, e4⟩ := hi _ _ eb.symm
      have hq : q = 0 := by simpa [hs] using e2
      have hp : p = 0 := by simpa [hs] using e4
      rw [hp, hq, zero_smul, zero_smul, add_zero] at h1
      exact hr (hi r 0 (by rw [h1, zero_smul, add_zero])).1
    refine ⟨(p * q' - p' * q) * t, a * (q' * r) + b * (-p' * r), a * (-q * s) + b * (p * s), mul_ne_zero hD ht, ?_⟩
    calc _ = a • ((p * q' - p' * q) • α) + b • ((p * q' - p' * q) • β) := by rw [mul_smul, h3]; module
      _ = _ := by rw [ea, eb]; module
end planes

end CasimirRoots
