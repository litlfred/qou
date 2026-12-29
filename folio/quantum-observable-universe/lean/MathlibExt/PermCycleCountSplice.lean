import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.GroupTheory.Perm.Option

/-!
# Counting cycles: adding a fixed point, and splicing a point into a cycle

`cycleCount f` is the number of cycles of a permutation of a finite type, fixed points included:
the number of classes of `SameCycle f`. Two moves on `Option α` change it in a controlled way:

* `optionCongr σ` adds the fixed point `none`, so `cycleCount (optionCongr σ) = cycleCount σ + 1`;
* `swap none (some a) * optionCongr σ` splices `none` into the cycle of `a`, just before `a`,
  so the count does not change.

Conjugation does not change the count. These are the combinatorial facts behind the value of a
Markov trace on the symmetric-group tower (Jones 1985, Theorem 16: `V_L(1) = (−2)^{p−1}`): each
cycle of the permutation of a closed braid is one component of the link.

Base: any finite type with decidable equality. No ring.
-/

namespace Equiv.Perm

open Equiv Equiv.Perm

variable {α : Type*} [DecidableEq α] [Fintype α]

/-- The number of cycles of `f`, fixed points included. -/
noncomputable def cycleCount (f : Perm α) : ℕ :=
  Nat.card (Quotient (SameCycle.setoid f))

omit [DecidableEq α] [Fintype α] in
/-- A count of classes is invariant under a map that respects and reflects the relations and
is onto up to the relation. -/
theorem card_quotient_eq_of {β : Type*} (r : Setoid α) (s : Setoid β)
    (φ : α → β) (hφ : ∀ x y, r x y ↔ s (φ x) (φ y)) (hsurj : ∀ b, ∃ x, s (φ x) b) :
    Nat.card (Quotient r) = Nat.card (Quotient s) := by
  refine Nat.card_congr (Equiv.ofBijective
    (Quotient.map φ fun x y h => (hφ x y).1 h) ⟨?_, ?_⟩)
  · rintro ⟨x⟩ ⟨y⟩ h
    exact Quotient.sound ((hφ x y).2 (Quotient.exact h))
  · rintro ⟨b⟩
    obtain ⟨x, hx⟩ := hsurj b
    exact ⟨⟦x⟧, Quotient.sound hx⟩

omit [DecidableEq α] [Fintype α] in
/-- The classes of `r` are counted by any onto map whose fibres are the classes. -/
theorem card_quotient_eq_card {β : Type*} (r : Setoid α)
    (φ : α → β) (hφ : ∀ x y, r x y ↔ φ x = φ y) (hsurj : Function.Surjective φ) :
    Nat.card (Quotient r) = Nat.card β := by
  refine Nat.card_congr (Equiv.ofBijective (Quotient.lift φ fun x y h => (hφ x y).1 h)
    ⟨?_, ?_⟩)
  · rintro ⟨x⟩ ⟨y⟩ h
    exact Quotient.sound ((hφ x y).2 h)
  · intro b
    obtain ⟨x, hx⟩ := hsurj b
    exact ⟨⟦x⟧, hx⟩

/-- **Conjugation does not change the number of cycles.** -/
theorem cycleCount_conj (f g : Perm α) : cycleCount (g * f * g⁻¹) = cycleCount f := by
  unfold cycleCount
  refine card_quotient_eq_of _ _ (fun x => g⁻¹ x) (fun x y => sameCycle_conj) fun b =>
    ⟨g b, by simp only [Perm.inv_def, Equiv.symm_apply_apply]; exact SameCycle.refl _ _⟩

omit [DecidableEq α] [Fintype α] in
theorem optionCongr_pow_apply (σ : Perm α) (n : ℕ) (o : Option α) :
    (optionCongr σ ^ n) o = o.map (σ ^ n) := by
  induction n generalizing o with
  | zero => cases o <;> rfl
  | succ n ih =>
      rw [pow_succ', Perm.mul_apply, ih, pow_succ']
      cases o <;> rfl

/-- `optionCongr σ` relates `some x`, `some y` exactly as `σ` relates `x`, `y`. -/
theorem sameCycle_optionCongr_some (σ : Perm α) (x y : α) :
    SameCycle (optionCongr σ) (some x) (some y) ↔ SameCycle σ x y := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    rw [optionCongr_pow_apply] at hn
    exact ⟨n, by simpa using Option.some.inj hn⟩
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    exact ⟨n, by rw [zpow_natCast, optionCongr_pow_apply]; simp [hn]⟩

theorem sameCycle_optionCongr_none_some (σ : Perm α) (y : α) :
    ¬ SameCycle (optionCongr σ) none (some y) := by
  intro h
  obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
  rw [optionCongr_pow_apply] at hn
  simp at hn

/-- **Adding a fixed point adds one cycle.** -/
theorem cycleCount_optionCongr (σ : Perm α) :
    cycleCount (optionCongr σ) = cycleCount σ + 1 := by
  unfold cycleCount
  rw [card_quotient_eq_card (SameCycle.setoid (optionCongr σ))
    (fun o => o.map (fun x => (⟦x⟧ : Quotient (SameCycle.setoid σ)))) ?_ ?_, Finite.card_option]
  · rintro (_ | x) (_ | y)
    · exact ⟨fun _ => rfl, fun _ => SameCycle.refl _ _⟩
    · simp only [Option.map_none, Option.map_some, reduceCtorEq, iff_false]
      exact sameCycle_optionCongr_none_some σ y
    · simp only [Option.map_none, Option.map_some, reduceCtorEq, iff_false]
      exact fun h => sameCycle_optionCongr_none_some σ x h.symm
    · simp only [Option.map_some, Option.some.injEq]
      show SameCycle _ _ _ ↔ _
      rw [sameCycle_optionCongr_some]
      exact ⟨fun h => Quotient.sound h, fun h => Quotient.exact h⟩
  · rintro (_ | b)
    · exact ⟨none, rfl⟩
    · induction b using Quotient.inductionOn with
      | h x => exact ⟨some x, rfl⟩

/-! ## Splicing a point into a cycle -/

section Splice

variable (σ : Perm α) (a : α)

/-- `none` spliced into the cycle of `a`, just before `a`. -/
def splice : Perm (Option α) := swap none (some a) * optionCongr σ

theorem splice_some (x : α) :
    splice σ a (some x) = if σ x = a then none else some (σ x) := by
  simp only [splice, Perm.mul_apply, optionCongr_apply, Option.map_some]
  split_ifs with h
  · rw [h, swap_apply_right]
  · rw [swap_apply_of_ne_of_ne (by simp) (by simpa using h)]

theorem splice_none : splice σ a none = some a := by
  simp [splice]

theorem sameCycle_splice_some_apply (x : α) :
    SameCycle (splice σ a) (some x) (some (σ x)) := by
  by_cases h : σ x = a
  · refine ⟨2, ?_⟩
    simp only [zpow_ofNat, pow_two, Perm.mul_apply, splice_some, h, if_true, splice_none]
  · exact ⟨1, by simp [splice_some, h]⟩

theorem sameCycle_splice_none : SameCycle (splice σ a) none (some a) :=
  ⟨1, by simp [splice_none]⟩

theorem splice_pow_some (x : α) : ∀ (n : ℕ) (y : α),
    (((splice σ a) ^ n) (some x) = some y → SameCycle σ x y) ∧
      (((splice σ a) ^ n) (some x) = none → SameCycle σ x a) := by
  intro n
  induction n with
  | zero =>
      intro y
      refine ⟨fun h => ?_, fun h => ?_⟩
      · simp only [pow_zero, Perm.one_apply, Option.some.injEq] at h
        rw [h]
      · simp at h
  | succ n ih =>
      intro y
      rw [pow_succ', Perm.mul_apply]
      rcases hcur : ((splice σ a) ^ n) (some x) with _ | w
      · have hxa := (ih y).2 hcur
        rw [splice_none]
        refine ⟨fun h => ?_, fun h => by simp at h⟩
        rw [← Option.some.inj h]; exact hxa
      · have hxw := (ih w).1 hcur
        rw [splice_some]
        split_ifs with hw
        · refine ⟨fun h => by simp at h, fun _ => ?_⟩
          rw [← hw]; exact hxw.trans (SameCycle.refl _ _ |>.apply_right)
        · refine ⟨fun h => ?_, fun h => by simp at h⟩
          rw [← Option.some.inj h]; exact hxw.trans (SameCycle.refl _ _ |>.apply_right)

theorem sameCycle_splice_some (x y : α) :
    SameCycle (splice σ a) (some x) (some y) ↔ SameCycle σ x y := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    exact (splice_pow_some σ a x n y).1 hn
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    rw [← hn]
    clear hn
    induction n with
    | zero => exact SameCycle.refl _ _
    | succ n ih =>
        rw [pow_succ', Perm.mul_apply]
        exact ih.trans (sameCycle_splice_some_apply σ a _)

/-- **Splicing a point into a cycle does not change the number of cycles.** -/
theorem cycleCount_splice : cycleCount (splice σ a) = cycleCount σ := by
  unfold cycleCount
  rw [card_quotient_eq_card (SameCycle.setoid (splice σ a))
    (fun o => (⟦o.getD a⟧ : Quotient (SameCycle.setoid σ))) ?_ ?_]
  · rintro (_ | x) (_ | y)
    · exact ⟨fun _ => rfl, fun _ => SameCycle.refl _ _⟩
    · show SameCycle _ _ _ ↔ _
      rw [Quotient.eq]
      show _ ↔ SameCycle σ a y
      rw [← sameCycle_splice_some σ a a y]
      exact ⟨fun h => (sameCycle_splice_none σ a).symm.trans h,
        fun h => (sameCycle_splice_none σ a).trans h⟩
    · show SameCycle _ _ _ ↔ _
      rw [Quotient.eq]
      show _ ↔ SameCycle σ x a
      rw [← sameCycle_splice_some σ a x a]
      exact ⟨fun h => h.trans (sameCycle_splice_none σ a),
        fun h => h.trans (sameCycle_splice_none σ a).symm⟩
    · show SameCycle _ _ _ ↔ _
      rw [Quotient.eq, sameCycle_splice_some]
      rfl
  · intro b
    induction b using Quotient.inductionOn with
    | h x => exact ⟨some x, rfl⟩

end Splice

/-! ## Transport, the identity, and bounds -/

omit [DecidableEq α] [Fintype α] in
theorem permCongr_pow_apply {β : Type*} (e : α ≃ β) (f : Perm α) (n : ℕ) (x : α) :
    (e.permCongr f ^ n) (e x) = e ((f ^ n) x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Perm.mul_apply, ih, pow_succ', Perm.mul_apply,
      Equiv.permCongr_apply, Equiv.symm_apply_apply]

omit [DecidableEq α] in
/-- **Transport along an equivalence does not change the number of cycles.** -/
theorem cycleCount_permCongr {β : Type*} (e : α ≃ β) (f : Perm α) :
    cycleCount (e.permCongr f) = cycleCount f := by
  have : Finite β := Finite.of_equiv α e
  unfold cycleCount
  symm
  refine card_quotient_eq_of _ _ e (fun x y => ?_) fun b => ⟨e.symm b, by simp; (try rfl)⟩
  show SameCycle f x y ↔ SameCycle (e.permCongr f) (e x) (e y)
  constructor
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    exact ⟨n, by rw [zpow_natCast, permCongr_pow_apply, hn]⟩
  · intro h
    obtain ⟨n, hn⟩ := h.exists_nat_pow_eq
    rw [permCongr_pow_apply] at hn
    exact ⟨n, by rw [zpow_natCast]; exact e.injective hn⟩

omit [DecidableEq α] in
/-- The identity has one cycle per point. -/
theorem cycleCount_one : cycleCount (1 : Perm α) = Fintype.card α := by
  unfold cycleCount
  rw [card_quotient_eq_card (SameCycle.setoid (1 : Perm α)) id (fun x y => sameCycle_one)
    Function.surjective_id, Nat.card_eq_fintype_card]

omit [DecidableEq α] in
theorem cycleCount_le (f : Perm α) : cycleCount f ≤ Fintype.card α := by
  unfold cycleCount
  rw [← Nat.card_eq_fintype_card]
  exact Nat.card_le_card_of_surjective _ Quotient.mk_surjective

omit [DecidableEq α] in
theorem cycleCount_pos [Nonempty α] (f : Perm α) : 0 < cycleCount f := by
  unfold cycleCount
  obtain ⟨a⟩ := ‹Nonempty α›
  have : Nonempty (Quotient (SameCycle.setoid f)) := ⟨⟦a⟧⟩
  exact Nat.card_pos

end Equiv.Perm
