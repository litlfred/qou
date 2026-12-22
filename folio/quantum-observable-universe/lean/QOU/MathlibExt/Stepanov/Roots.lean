import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic

/-!
# `d`-th roots in a finite field

When `c * d = q - 1`, an element `a` with `a ^ c = 1` has exactly `d` roots of order `d`
(`card_pow_eq_of_pow_eq_one`). The proof only counts: the `d`-th power map sends the `q - 1` units
into the set `a ^ c = 1`, which has at most `c` elements, with fibres of at most `d` elements.
-/

set_option autoImplicit false

open Polynomial

namespace FiniteField

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem card_pow_eq_le {d : ℕ} (hd : 0 < d) (a : F) :
    (Finset.univ.filter fun y : F => y ^ d = a).card ≤ d := by
  refine (Finset.card_le_card fun y hy => ?_).trans ((Multiset.toFinset_card_le _).trans
    (card_nthRoots d a))
  rw [Multiset.mem_toFinset, mem_nthRoots hd]
  exact (Finset.mem_filter.1 hy).2

theorem card_pow_eq_of_pow_eq_one {c d : ℕ} (hcd : c * d = Fintype.card F - 1) {a : F}
    (ha : a ^ c = 1) : (Finset.univ.filter fun y : F => y ^ d = a).card = d := by
  have hq := Fintype.one_lt_card (α := F)
  have hc : 0 < c := Nat.pos_of_ne_zero fun h => by rw [h, zero_mul] at hcd; omega
  have hd : 0 < d := Nat.pos_of_ne_zero fun h => by rw [h, mul_zero] at hcd; omega
  set A := Finset.univ.filter fun a : F => a ^ c = 1
  have hA : A.card ≤ c := card_pow_eq_le hc 1
  have hsum : ∑ b ∈ A, (Finset.univ.filter fun y : F => y ^ d = b).card = c * d := by
    have h1 : (Finset.univ.filter fun y : F => y ≠ 0).card = c * d := by
      rw [hcd, Finset.filter_ne' , Finset.card_erase_of_mem (Finset.mem_univ _),
        Finset.card_univ]
    rw [← h1, Finset.card_eq_sum_card_fiberwise (f := fun y : F => y ^ d) (t := A)]
    · refine Finset.sum_congr rfl fun b hb => congrArg Finset.card ?_
      have hb0 : b ≠ 0 := by
        rintro rfl; rw [Finset.mem_filter, zero_pow hc.ne'] at hb; exact zero_ne_one hb.2
      ext y
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have : y ^ d = b → y ≠ 0 := by rintro h rfl; rw [zero_pow hd.ne'] at h; exact hb0 h.symm
      tauto
    · intro y hy
      simp only [Finset.coe_filter, Set.mem_setOf_eq, Finset.mem_univ, true_and, A] at hy ⊢
      rw [← pow_mul, mul_comm, hcd]
      exact FiniteField.pow_card_sub_one_eq_one y hy
  have hle : ∀ b ∈ A, (Finset.univ.filter fun y : F => y ^ d = b).card ≤ d :=
    fun b _ => card_pow_eq_le hd b
  refine le_antisymm (card_pow_eq_le hd a) ?_
  by_contra hlt
  push_neg at hlt
  have : ∑ b ∈ A, (Finset.univ.filter fun y : F => y ^ d = b).card < ∑ _b ∈ A, d :=
    Finset.sum_lt_sum hle ⟨a, Finset.mem_filter.2 ⟨Finset.mem_univ _, ha⟩, hlt⟩
  rw [hsum, Finset.sum_const, smul_eq_mul] at this
  nlinarith

theorem card_pow_eq_zero_of_pow_ne_one {c d : ℕ} (hcd : c * d = Fintype.card F - 1) {a : F}
    (ha0 : a ≠ 0) (ha : a ^ c ≠ 1) : (Finset.univ.filter fun y : F => y ^ d = a).card = 0 := by
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  rintro y - rfl
  have hy : y ≠ 0 := by
    rintro rfl
    rcases Nat.eq_zero_or_pos d with hd | hd
    · subst hd; rw [pow_zero, one_pow] at ha; exact ha rfl
    · exact ha0 (zero_pow hd.ne')
  apply ha
  rw [← pow_mul, mul_comm, hcd]
  exact FiniteField.pow_card_sub_one_eq_one y hy

theorem card_pow_eq_zero {d : ℕ} (hd : 0 < d) :
    (Finset.univ.filter fun y : F => y ^ d = 0).card = 1 := by
  rw [Finset.card_eq_one]
  exact ⟨0, by ext y; simp [pow_eq_zero_iff hd.ne']⟩

end FiniteField
