import Mathlib.Order.Interval.Finset.SuccPred
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Int.Interval
import Mathlib.Tactic

/-!
# The signature rule

A *signature* is a function `w : ℤ → ℤ` with values `1`, `-1` and `0`. Cancel pairs of a `1` and a
later `-1` until none is left. What remains is a row of `-1`s followed by a row of `1`s. The
lowering operator turns the first remaining `1` into `-1`, and the raising operator turns the last
remaining `-1` into `1`.

* `IsLow w p`, `IsHigh w p`: `p` is the place of the first remaining `1`, or of the last remaining
  `-1`, in terms of the partial sums of `w`;
* `IsLow.unique`, `IsHigh.unique`: there is at most one such place;
* `isHigh_flip_iff`: the two operators are inverse to each other;
* `exists_isHigh`, `exists_isLow`: the place exists as soon as some partial sum is negative, or
  some final sum is positive.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset

/-- The sum of the letters at the places `a ≤ x < b`. -/
def part (w : ℤ → ℤ) (a b : ℤ) : ℤ := ∑ x ∈ Ico a b, w x

@[simp] theorem part_self (w : ℤ → ℤ) (a : ℤ) : part w a a = 0 := by simp [part]

theorem part_add (w : ℤ → ℤ) {a b c : ℤ} (h : a ≤ b) (h' : b ≤ c) :
    part w a b + part w b c = part w a c := by
  rw [part, part, part, ← Ico_union_Ico_eq_Ico h h', sum_union (Ico_disjoint_Ico_consecutive a b c)]

theorem part_one (w : ℤ → ℤ) (a : ℤ) : part w a (a + 1) = w a := by
  have : Ico a (a + 1) = {a} := by ext x; simp; omega
  rw [part, this, sum_singleton]

theorem part_succ (w : ℤ → ℤ) {a b : ℤ} (h : a ≤ b) : part w a (b + 1) = part w a b + w b := by
  rw [← part_add w h (by omega : b ≤ b + 1), part_one]

theorem part_congr {w w' : ℤ → ℤ} {a b : ℤ} (h : ∀ x, a ≤ x → x < b → w x = w' x) :
    part w a b = part w' a b := sum_congr rfl fun x hx => by
  rw [mem_Ico] at hx; exact h x hx.1 hx.2

theorem part_eq_zero {w : ℤ → ℤ} {a b : ℤ} (h : ∀ x, a ≤ x → x < b → w x = 0) :
    part w a b = 0 := sum_eq_zero fun x hx => by
  rw [mem_Ico] at hx; exact h x hx.1 hx.2

/-- `p` is the place of the first `1` that is not cancelled. -/
structure IsLow (w : ℤ → ℤ) (p : ℤ) : Prop where
  val : w p = 1
  left : ∀ a ≤ p, part w a p ≤ 0
  right : ∀ b, p < b → 0 < part w p b

/-- `p` is the place of the last `-1` that is not cancelled. -/
structure IsHigh (w : ℤ → ℤ) (p : ℤ) : Prop where
  val : w p = -1
  left : ∀ a ≤ p, part w a (p + 1) < 0
  right : ∀ b, p < b → 0 ≤ part w (p + 1) b

theorem IsLow.unique {w : ℤ → ℤ} {p q : ℤ} (hp : IsLow w p) (hq : IsLow w q) : p = q := by
  rcases lt_trichotomy p q with h | h | h
  · exact absurd (hp.right q h) (not_lt.2 (hq.left p h.le))
  · exact h
  · exact absurd (hq.right p h) (not_lt.2 (hp.left q h.le))

theorem IsHigh.unique {w : ℤ → ℤ} {p q : ℤ} (hp : IsHigh w p) (hq : IsHigh w q) : p = q := by
  rcases lt_trichotomy p q with h | h | h
  · exact absurd (hp.right (q + 1) (by omega)) (not_le.2 (hq.left (p + 1) (by omega)))
  · exact h
  · exact absurd (hq.right (p + 1) (by omega)) (not_le.2 (hp.left (q + 1) (by omega)))

section Flip

variable {w w' : ℤ → ℤ} {p : ℤ}

/-- **Lowering and raising are inverse to each other.** If `w` and `w'` differ only at `p`, where
`w` has the letter `1` and `w'` the letter `-1`, then `p` is the place for lowering `w` exactly
when it is the place for raising `w'`. -/
theorem isHigh_flip_iff (h : w p = 1) (h' : w' p = -1) (hw : ∀ x, x ≠ p → w x = w' x) :
    IsLow w p ↔ IsHigh w' p := by
  have hl : ∀ a ≤ p, part w' a (p + 1) = part w a p - 1 := fun a ha => by
    rw [part_succ w' ha, h', part_congr fun x _ hx => (hw x (by omega)).symm]; ring
  have hr : ∀ b, p < b → part w p b = 1 + part w' (p + 1) b := fun b hb => by
    rw [← part_add w (by omega : p ≤ p + 1) (by omega), part_one, h,
      part_congr fun x hx _ => hw x (by omega)]
  constructor
  · intro H
    exact ⟨h', fun a ha => by have := H.left a ha; rw [hl a ha]; omega,
      fun b hb => by have := H.right b hb; rw [hr b hb] at this; omega⟩
  · intro H
    exact ⟨h, fun a ha => by have := H.left a ha; rw [hl a ha] at this; omega,
      fun b hb => by have := H.right b hb; rw [hr b hb]; omega⟩

end Flip

/-- **A place for raising exists** as soon as the letters before some place have a negative sum. -/
theorem exists_isHigh {w : ℤ → ℤ} (hw : ∀ x, -1 ≤ w x) {m n : ℤ} (hm : ∀ x < m, w x = 0)
    (hn : ∀ x, n ≤ x → w x = 0) {c : ℤ} (hmc : m ≤ c) (hc : part w m c < 0) :
    ∃ p, IsHigh w p := by
  let N := max n c
  have hne : (Icc m N).Nonempty := ⟨m, mem_Icc.2 ⟨le_rfl, by omega⟩⟩
  obtain ⟨y, hy, hmin⟩ := exists_min_image (Icc m N) (part w m) hne
  have hne' : ((Icc m N).filter fun x => part w m x = part w m y).Nonempty :=
    ⟨y, mem_filter.2 ⟨hy, rfl⟩⟩
  let z := ((Icc m N).filter fun x => part w m x = part w m y).min' hne'
  have hz := min'_mem _ hne'
  rw [mem_filter, mem_Icc] at hz
  have hz' : ∀ x, m ≤ x → x < z → part w m y < part w m x := fun x h1 h2 => by
    have h3 : x ∈ Icc m N := mem_Icc.2 ⟨h1, by omega⟩
    refine lt_of_le_of_ne (hmin x h3) fun h4 => ?_
    exact absurd (min'_le _ x (mem_filter.2 ⟨h3, h4.symm⟩)) (not_le.2 h2)
  have h0 : part w m y < 0 := (hmin c (mem_Icc.2 ⟨hmc, by omega⟩)).trans_lt hc
  have hmz : m < z := by
    rcases hz.1.1.lt_or_eq with h | h
    · exact h
    · have := hz.2
      rw [← h, part_self] at this
      omega
  have h1 := part_succ w (by omega : m ≤ z - 1)
  rw [sub_add_cancel, hz.2] at h1
  have h2 := hz' (z - 1) (by omega) (by omega)
  have h3 := hw (z - 1)
  have hall : ∀ x, m ≤ x → part w m y ≤ part w m x := fun x hx => by
    by_cases h : x ≤ N
    · exact hmin x (mem_Icc.2 ⟨hx, h⟩)
    · rw [← part_add w (by omega : m ≤ N) (by omega : N ≤ x),
        part_eq_zero (a := N) fun t ht _ => hn t (by omega), add_zero]
      exact hmin N (mem_Icc.2 ⟨by omega, le_rfl⟩)
  refine ⟨z - 1, ⟨?_, fun a ha => ?_, fun b hb => ?_⟩⟩
  · by_contra h
    have h5 : 0 ≤ w (z - 1) := by omega
    omega
  · rw [sub_add_cancel]
    by_cases h : m ≤ a
    · have h4 := part_add w h (by omega : a ≤ z)
      have h5 := hz' a h (by omega)
      rw [hz.2] at h4
      omega
    · rw [← part_add w (by omega : a ≤ m) hmz.le, part_eq_zero fun t _ ht => hm t ht, zero_add,
        hz.2]
      exact h0
  · rw [sub_add_cancel]
    have h4 := part_add w hmz.le (by omega : z ≤ b)
    have h5 := hall b (by omega)
    rw [hz.2] at h4
    omega

/-- **A place for lowering exists** as soon as the letters from some place on have a positive
sum. -/
theorem exists_isLow {w : ℤ → ℤ} (hw : ∀ x, w x ≤ 1) {m n : ℤ} (hm : ∀ x < m, w x = 0)
    (hn : ∀ x, n ≤ x → w x = 0) {c : ℤ} (hc : 0 < part w c (max c n)) :
    ∃ p, IsLow w p := by
  -- reverse the order and the sign
  let w' : ℤ → ℤ := fun x => -w (-x)
  have key : ∀ a b, part w' a b = -part w (1 - b) (1 - a) := fun a b => by
    rw [part, part, ← sum_neg_distrib]
    refine sum_nbij' (fun x => -x) (fun x => -x) ?_ ?_ ?_ ?_ ?_
    · intro x hx; rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega)
    · intro x hx; rw [mem_Ico] at hx; exact mem_Ico.2 (by (try dsimp only); omega)
    · intro x _; exact neg_neg x
    · intro x _; exact neg_neg x
    · intro x _; rfl
  have hcn : c < n := by
    by_contra h
    rw [max_eq_left (by omega), part_self] at hc
    exact lt_irrefl _ hc
  rw [max_eq_right hcn.le] at hc
  obtain ⟨p, hp⟩ := exists_isHigh (w := w') (fun x => by have := hw (-x); simp only [w']; omega)
    (m := 1 - n) (n := 1 - m) (fun x hx => by simp only [w']; rw [hn _ (by omega), neg_zero])
    (fun x hx => by simp only [w']; rw [hm _ (by omega), neg_zero]) (c := 1 - c) (by omega) (by
      rw [key]; simpa using hc)
  refine ⟨-p, ⟨by have := hp.val; simp only [w'] at this; omega, fun a ha => ?_, fun b hb => ?_⟩⟩
  · have := hp.right (1 - a) (by omega)
    rw [key] at this
    rw [show (1 : ℤ) - (1 - a) = a by ring, show 1 - (p + 1) = -p by ring] at this
    omega
  · have := hp.left (1 - b) (by omega)
    rw [key] at this
    rw [show (1 : ℤ) - (1 - b) = b by ring, show 1 - (p + 1) = -p by ring] at this
    omega

end MisraMiwa
