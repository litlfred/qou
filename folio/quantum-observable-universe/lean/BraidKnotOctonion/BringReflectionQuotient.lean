/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.BringsSurface.BringMapAutomorphisms
import QOU.BringsSurface.BringH1Standard
import Mathlib.GroupTheory.Index
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Data.Fintype.Units

set_option autoImplicit false

/-!
# The automorphism group of Bring's regular map and the quotient by its central reflection

Darts are the elements of `S₅`. The vertex, the edge and the face of a dart `x` are the cosets `x⟨S⟩`, `x⟨A⟩` and `x⟨F⟩`, `F = A S`. The
reflection `c` sends `x` to `x T`. It sends the vertex of `x` to the vertex of `x T`, the edge of `x` to the edge of `x T`, and the face of
`x` to the face of `x T A`, because it exchanges the two sides of an edge.

* `mapAut_equiv`: the permutations of the darts that commute with the edge involution and that commute with the rotation or invert it are
  the group `S₅ × {1, -1}`, of order `240`.
* `quotient_by_c`: `c` fixes no vertex, edge or face. The triangles of the quotient are the darts, and the reflections in the sides of a
  triangle are the right multiplications by `T`, `S T` and `A T`. The quotient has `15` vertices, `30` edges and `12` faces; it is
  connected, and
  no choice of signs of the triangles is reversed by all three reflections.
-/

namespace QOU.BraidKnotOctonion.BringReflection

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringMapChain
open QOU.BringsSurface.BringH1Standard (F)
open QOU.Brings.ReflectionParity (T T_involutive)
open QOU.BringsSurface.BringMapAutomorphisms

/-- `(g, 1) ↦ g` and `(g, -1) ↦ g T`. -/
def tw (p : Perm (Fin 5) × ℤˣ) : Perm (Fin 5) := if p.2 = 1 then p.1 else p.1 * T

/-- **The automorphisms of the map**, with those that reverse the orientation. -/
def mapAut : Subgroup (Perm (Perm (Fin 5))) where
  carrier := {f | (SemiconjBy f σ σ ∨ SemiconjBy f σ σ⁻¹) ∧ SemiconjBy f α α}
  one_mem' := ⟨Or.inl (SemiconjBy.one_left _), SemiconjBy.one_left _⟩
  mul_mem' := by
    rintro a b ⟨ha | ha, ha'⟩ ⟨hb | hb, hb'⟩
    · exact ⟨Or.inl (ha.mul_left hb), ha'.mul_left hb'⟩
    · exact ⟨Or.inr (ha.inv_right.mul_left hb), ha'.mul_left hb'⟩
    · exact ⟨Or.inr (ha.mul_left hb), ha'.mul_left hb'⟩
    · exact ⟨Or.inl (by simpa using ha.inv_right.mul_left hb), ha'.mul_left hb'⟩
  inv_mem' := by
    rintro a ⟨ha | ha, ha'⟩
    · exact ⟨Or.inl ha.inv_symm_left, ha'.inv_symm_left⟩
    · exact ⟨Or.inr (by simpa using ha.inv_symm_left.inv_right), ha'.inv_symm_left⟩

theorem tw_apply_mul (g h : Perm (Fin 5)) (s t : ℤˣ) (x : Perm (Fin 5)) : tw (g * h * x, s * t) = tw (g * tw (h * x, t), s) := by
  unfold tw
  rcases Int.units_eq_one_or s with rfl | rfl <;> rcases Int.units_eq_one_or t with rfl | rfl <;> simp [mul_assoc, T_involutive]

/-- **The automorphism group of the Bring map is `S₅ × {1, -1}`**: `(g, 1)` is `x ↦ g x` and `(g, -1)` is `x ↦ g x T`. -/
theorem mapAut_equiv : (∃ E : Perm (Fin 5) × ℤˣ ≃* mapAut, ∀ g s x, (E (g, s)).1 x = tw (g * x, s)) ∧ Nat.card mapAut = 240 := by
  let f : Perm (Fin 5) × ℤˣ → Perm (Perm (Fin 5)) := fun p => Equiv.mulLeft p.1 * if p.2 = 1 then 1 else Equiv.mulRight T
  have hf : ∀ g s x, f (g, s) x = tw (g * x, s) := fun g s x => by
    change (Equiv.mulLeft g * if s = 1 then 1 else Equiv.mulRight T) x = tw (g * x, s)
    unfold tw
    split_ifs with h
    · rfl
    · exact (mul_assoc _ _ _).symm
  have hm : ∀ p, f p ∈ mapAut := fun ⟨g, s⟩ => by
    have h1 := mulLeft_commutes g
    have h2 : (Equiv.mulLeft g) ∈ mapAut := ⟨Or.inl h1.1, h1.2⟩
    refine Subgroup.mul_mem _ h2 ?_
    change (if s = 1 then 1 else Equiv.mulRight T) ∈ mapAut
    split_ifs
    · exact Subgroup.one_mem _
    · exact ⟨Or.inr reflection_reverses.1, reflection_reverses.2⟩
  let φ : Perm (Fin 5) × ℤˣ →* mapAut := MonoidHom.mk' (fun p => ⟨f p, hm p⟩) fun ⟨g, s⟩ ⟨h, t⟩ => Subtype.ext <| Equiv.ext fun x => by
    change f (g * h, s * t) x = f (g, s) (f (h, t) x)
    rw [hf, hf, hf, tw_apply_mul]
  have hb : Function.Bijective φ := by
    constructor
    · rintro ⟨g, s⟩ ⟨h, t⟩ he
      have h1 : ∀ x, tw (g * x, s) = tw (h * x, t) := fun x => by
        rw [← hf, ← hf]; exact Equiv.congr_fun (congrArg Subtype.val he) x
      have e0 := h1 1
      have e1 := h1 S
      rcases Int.units_eq_one_or s with rfl | rfl <;> rcases Int.units_eq_one_or t with rfl | rfl
      · simp only [tw, if_true, mul_one] at e0
        rw [e0]
      · exfalso
        simp only [tw, if_true, if_neg (show (-1 : ℤˣ) ≠ 1 by decide), mul_one] at e0 e1
        rw [e0, mul_assoc, mul_assoc] at e1
        exact absurd (mul_left_cancel e1) (by decide)
      · exfalso
        simp only [tw, if_true, if_neg (show (-1 : ℤˣ) ≠ 1 by decide), mul_one] at e0 e1
        rw [← e0, mul_assoc, mul_assoc] at e1
        exact absurd (mul_left_cancel e1) (by decide)
      · simp only [tw, if_neg (show (-1 : ℤˣ) ≠ 1 by decide), mul_one] at e0
        rw [mul_right_cancel e0]
    · rintro ⟨a, h1 | h1, h2⟩
      · refine ⟨(a 1, 1), Subtype.ext <| Equiv.ext fun x => ?_⟩
        change f (a 1, 1) x = a x
        rw [hf, commutes_eq_mulLeft a h1 h2 x]; rfl
      · refine ⟨(a T, -1), Subtype.ext <| Equiv.ext fun x => ?_⟩
        change f (a T, -1) x = a x
        rw [hf, reverses_eq_mulLeft_mul_T a h1 h2 x, ← mul_assoc]; rfl
  refine ⟨⟨MulEquiv.ofBijective φ hb, hf⟩, ?_⟩
  rw [← Nat.card_congr (Equiv.ofBijective φ hb), Nat.card_prod, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_perm]
  rfl

/-! ## The quotient -/

theorem mem_closure_iff {s : Set (Perm (Fin 5))} {L : List (Perm (Fin 5))} (h1 : 1 ∈ L) (hm : ∀ a ∈ L, ∀ b ∈ L, a * b ∈ L)
    (hi : ∀ a ∈ L, a⁻¹ ∈ L) (hs : ∀ a ∈ s, a ∈ L) (hL : ∀ a ∈ L, a ∈ Subgroup.closure s) (τ : Perm (Fin 5)) :
    τ ∈ Subgroup.closure s ↔ τ ∈ L := by
  let K : Subgroup (Perm (Fin 5)) :=
    { carrier := {a | a ∈ L}
      one_mem' := h1
      mul_mem' := fun ha hb => hm _ ha _ hb
      inv_mem' := fun ha => hi _ ha }
  exact ⟨fun h => ((Subgroup.closure_le K).2 hs) h, hL τ⟩

theorem card_cosets {H : Subgroup (Perm (Fin 5))} {L : List (Perm (Fin 5))} (h : ∀ τ, τ ∈ H ↔ τ ∈ L) (hn : L.Nodup) {m : ℕ}
    (hm : L.length * m = 120) : Nat.card (Perm (Fin 5) ⧸ H) = m := by
  have h1 : Nat.card H = L.length := by
    rw [Nat.card_congr (Equiv.subtypeEquivRight fun τ => (h τ).trans List.mem_toFinset.symm), Nat.card_eq_fintype_card, Fintype.card_coe,
      List.toFinset_card_of_nodup hn]
  have h2 := H.card_mul_index
  rw [h1, Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin] at h2
  have h3 : L.length * H.index = L.length * m := h2.trans hm.symm
  have h4 : 0 < L.length := Nat.pos_of_ne_zero fun h0 => by rw [h0, zero_mul] at hm; exact absurd hm (by decide)
  exact Nat.eq_of_mul_eq_mul_left h4 h3

/-- The three lists of the stabilisers of the cells of the quotient. -/
def LV : List (Perm (Fin 5)) := [1, S, S * S, S * S * S, T, S * T, S * S * T, S * S * S * T]
def LE : List (Perm (Fin 5)) := [1, A, T, A * T]
def LF : List (Perm (Fin 5)) :=
  [1, S * A, S * A * (S * A), S * A * (S * A) * (S * A), S * A * (S * A) * (S * A) * (S * A),
    A * T, S * A * (A * T), S * A * (S * A) * (A * T), S * A * (S * A) * (S * A) * (A * T), S * A * (S * A) * (S * A) * (S * A) * (A * T)]

theorem list_mem₄ {G : Type*} [Group G] (H : Subgroup G) {a t : G} (ha : a ∈ H) (ht : t ∈ H) :
    ∀ x ∈ [1, a, a * a, a * a * a, t, a * t, a * a * t, a * a * a * t], x ∈ H := by
  have h2 := H.mul_mem ha ha
  have h3 := H.mul_mem h2 ha
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨H.one_mem, ha, h2, h3, ht, H.mul_mem ha ht, H.mul_mem h2 ht, H.mul_mem h3 ht⟩

theorem list_mem₂ {G : Type*} [Group G] (H : Subgroup G) {a t : G} (ha : a ∈ H) (ht : t ∈ H) : ∀ x ∈ [1, a, t, a * t], x ∈ H := by
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨H.one_mem, ha, ht, H.mul_mem ha ht⟩

theorem list_mem₅ {G : Type*} [Group G] (H : Subgroup G) {a t : G} (ha : a ∈ H) (ht : t ∈ H) :
    ∀ x ∈ [1, a, a * a, a * a * a, a * a * a * a, t, a * t, a * a * t, a * a * a * t, a * a * a * a * t], x ∈ H := by
  have h2 := H.mul_mem ha ha
  have h3 := H.mul_mem h2 ha
  have h4 := H.mul_mem h3 ha
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  exact ⟨H.one_mem, ha, h2, h3, h4, ht, H.mul_mem ha ht, H.mul_mem h2 ht, H.mul_mem h3 ht, H.mul_mem h4 ht⟩

theorem mem_of_mul_T {H : Subgroup (Perm (Fin 5))} {a : Perm (Fin 5)} (h : a * T ∈ H) (hT : T ∈ H) : a ∈ H := by
  have h1 := H.mul_mem h hT
  rwa [mul_assoc, T_involutive, mul_one] at h1

theorem mem_LV (τ : Perm (Fin 5)) : τ ∈ Subgroup.closure ({T, S * T} : Set (Perm (Fin 5))) ↔ τ ∈ LV :=
  have hT : T ∈ Subgroup.closure ({T, S * T} : Set (Perm (Fin 5))) := Subgroup.subset_closure (Or.inl rfl)
  mem_closure_iff (by decide +kernel) (by decide +kernel) (by decide +kernel) (by rintro a (rfl | rfl) <;> decide +kernel)
    (list_mem₄ _ (mem_of_mul_T (Subgroup.subset_closure (Or.inr rfl)) hT) hT) τ

theorem mem_LE (τ : Perm (Fin 5)) : τ ∈ Subgroup.closure ({T, A * T} : Set (Perm (Fin 5))) ↔ τ ∈ LE :=
  have hT : T ∈ Subgroup.closure ({T, A * T} : Set (Perm (Fin 5))) := Subgroup.subset_closure (Or.inl rfl)
  mem_closure_iff (by decide +kernel) (by decide +kernel) (by decide +kernel) (by rintro a (rfl | rfl) <;> decide +kernel)
    (list_mem₂ _ (mem_of_mul_T (Subgroup.subset_closure (Or.inr rfl)) hT) hT) τ

theorem mem_LF (τ : Perm (Fin 5)) : τ ∈ Subgroup.closure ({S * T, A * T} : Set (Perm (Fin 5))) ↔ τ ∈ LF := by
  have hA : A * T ∈ Subgroup.closure ({S * T, A * T} : Set (Perm (Fin 5))) := Subgroup.subset_closure (Or.inr rfl)
  have hS : S * A ∈ Subgroup.closure ({S * T, A * T} : Set (Perm (Fin 5))) := by
    have h := Subgroup.mul_mem _ (Subgroup.subset_closure (Or.inl rfl) : S * T ∈ Subgroup.closure ({S * T, A * T} : Set (Perm (Fin 5)))) hA
    rwa [show S * T * (A * T) = S * A by decide +kernel] at h
  exact mem_closure_iff (by decide +kernel) (by decide +kernel) (by decide +kernel) (by rintro a (rfl | rfl) <;> decide +kernel)
    (list_mem₅ _ hS hA) τ

theorem mem_zpowers_list {g : Perm (Fin 5)} {L : List (Perm (Fin 5))} (h1 : 1 ∈ L) (hm : ∀ a ∈ L, ∀ b ∈ L, a * b ∈ L)
    (hi : ∀ a ∈ L, a⁻¹ ∈ L) (hs : g ∈ L) (hL : ∀ a ∈ L, ∃ n : Fin 5, a = g ^ n.val) (τ : Perm (Fin 5)) :
    τ ∈ Subgroup.zpowers g ↔ τ ∈ L := by
  rw [Subgroup.zpowers_eq_closure]
  refine mem_closure_iff h1 hm hi (fun a ha => by rw [Set.mem_singleton_iff.1 ha]; exact hs) (fun a ha => ?_) τ
  obtain ⟨n, hn⟩ := hL a ha
  rw [hn]
  exact Subgroup.pow_mem _ (Subgroup.subset_closure (Set.mem_singleton g)) _

theorem mem_S (τ : Perm (Fin 5)) : τ ∈ Subgroup.zpowers S ↔ τ ∈ [1, S, S * S, S * S * S] :=
  mem_zpowers_list (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) τ

theorem mem_A (τ : Perm (Fin 5)) : τ ∈ Subgroup.zpowers A ↔ τ ∈ [1, A] :=
  mem_zpowers_list (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) τ

theorem mem_F (τ : Perm (Fin 5)) : τ ∈ Subgroup.zpowers F ↔ τ ∈ [1, F, F * F, F * F * F, F * F * F * F] :=
  mem_zpowers_list (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) τ

/-- **The quotient of the Bring map by `c`.** -/
theorem quotient_by_c :
    (∀ x : Perm (Fin 5), (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers S) ≠ QuotientGroup.mk x ∧
      (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers A) ≠ QuotientGroup.mk x ∧
      (QuotientGroup.mk (x * T * A) : Perm (Fin 5) ⧸ Subgroup.zpowers F) ≠ QuotientGroup.mk x) ∧
    (∀ x y : Perm (Fin 5),
      ((QuotientGroup.mk x : Perm (Fin 5) ⧸ Subgroup.closure {T, S * T}) = QuotientGroup.mk y ↔
        (QuotientGroup.mk x : Perm (Fin 5) ⧸ Subgroup.zpowers S) = QuotientGroup.mk y ∨
        (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers S) = QuotientGroup.mk y) ∧
      ((QuotientGroup.mk x : Perm (Fin 5) ⧸ Subgroup.closure {T, A * T}) = QuotientGroup.mk y ↔
        (QuotientGroup.mk x : Perm (Fin 5) ⧸ Subgroup.zpowers A) = QuotientGroup.mk y ∨
        (QuotientGroup.mk (x * T) : Perm (Fin 5) ⧸ Subgroup.zpowers A) = QuotientGroup.mk y) ∧
      ((QuotientGroup.mk x : Perm (Fin 5) ⧸ Subgroup.closure {S * T, A * T}) = QuotientGroup.mk y ↔
        (QuotientGroup.mk (x * A) : Perm (Fin 5) ⧸ Subgroup.zpowers F) = QuotientGroup.mk (y * A) ∨
        (QuotientGroup.mk (x * A * T * A) : Perm (Fin 5) ⧸ Subgroup.zpowers F) = QuotientGroup.mk (y * A))) ∧
    (Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {T, S * T}) = 15 ∧ Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {T, A * T}) = 30 ∧
      Nat.card (Perm (Fin 5) ⧸ Subgroup.closure {S * T, A * T}) = 12 ∧ (15 : ℤ) - 30 + 12 = -3) ∧
    Subgroup.closure {T, S * T, A * T} = ⊤ ∧
    ¬ ∃ h : Perm (Fin 5) → ℤˣ, ∀ x, h (x * T) = -h x ∧ h (x * (S * T)) = -h x ∧ h (x * (A * T)) = -h x := by
  refine ⟨fun x => ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩, fun x y => ⟨?_, ?_, ?_⟩, ⟨card_cosets mem_LV (by decide +kernel) rfl,
      card_cosets mem_LE (by decide +kernel) rfl,
    card_cosets mem_LF (by decide +kernel) rfl, by norm_num⟩, ?_, ?_⟩
  · have h1 := (mem_S _).1 (QuotientGroup.eq.1 h.symm)
    rw [inv_mul_cancel_left] at h1
    exact absurd h1 (by decide +kernel)
  · have h1 := (mem_A _).1 (QuotientGroup.eq.1 h.symm)
    rw [inv_mul_cancel_left] at h1
    exact absurd h1 (by decide +kernel)
  · have h1 := (mem_F _).1 (QuotientGroup.eq.1 h.symm)
    rw [mul_assoc x T A, inv_mul_cancel_left] at h1
    exact absurd h1 (by decide +kernel)
  · rw [QuotientGroup.eq, QuotientGroup.eq, QuotientGroup.eq, mem_LV, mem_S, mem_S, mul_inv_rev, mul_assoc T⁻¹]
    generalize x⁻¹ * y = z
    revert z; decide +kernel
  · rw [QuotientGroup.eq, QuotientGroup.eq, QuotientGroup.eq, mem_LE, mem_A, mem_A, mul_inv_rev, mul_assoc T⁻¹]
    generalize x⁻¹ * y = z
    revert z; decide +kernel
  · rw [QuotientGroup.eq, QuotientGroup.eq, QuotientGroup.eq, mem_LF, mem_F, mem_F,
      show (x * A)⁻¹ * (y * A) = A⁻¹ * (x⁻¹ * y) * A by group, show (x * A * T * A)⁻¹ * (y * A) = A⁻¹ * T⁻¹ * A⁻¹ * (x⁻¹ * y) * A by group]
    generalize x⁻¹ * y = z
    revert z; decide +kernel
  · have hT : T ∈ Subgroup.closure ({T, S * T, A * T} : Set (Perm (Fin 5))) := Subgroup.subset_closure (Or.inl rfl)
    rw [eq_top_iff, ← closure_S_A, Subgroup.closure_le]
    rintro a (rfl | rfl)
    · have h := Subgroup.mul_mem _ (Subgroup.subset_closure (Or.inr (Or.inl rfl)) :
        S * T ∈ Subgroup.closure ({T, S * T, A * T} : Set (Perm (Fin 5)))) hT
      rwa [mul_assoc, T_involutive, mul_one] at h
    · have h := Subgroup.mul_mem _ (Subgroup.subset_closure (Or.inr (Or.inr rfl)) :
        A * T ∈ Subgroup.closure ({T, S * T, A * T} : Set (Perm (Fin 5)))) hT
      rwa [mul_assoc, T_involutive, mul_one] at h
  · rintro ⟨h, hh⟩
    have hS : ∀ x, h (x * S) = h x := fun x => by
      have h1 := (hh (x * (S * T))).1
      rwa [(hh x).2.1, neg_neg, mul_assoc x, mul_assoc S, T_involutive, mul_one] at h1
    have hA : ∀ x, h (x * A) = h x := fun x => by
      have h1 := (hh (x * (A * T))).1
      rwa [(hh x).2.2, neg_neg, mul_assoc x, mul_assoc A, T_involutive, mul_one] at h1
    have h2 : h 1 = -h 1 := by
      have h3 := (hh 1).1
      rw [one_mul, show T = S * S * A * S * S * A * S * S * A by decide +kernel] at h3
      simp only [hS, hA] at h3
      have h4 := hS 1; have h5 := hA 1
      rw [one_mul] at h4
      rwa [h4] at h3
    exact absurd h2 (by rcases Int.units_eq_one_or (h 1) with h4 | h4 <;> rw [h4] <;> decide)

end QOU.BraidKnotOctonion.BringReflection
