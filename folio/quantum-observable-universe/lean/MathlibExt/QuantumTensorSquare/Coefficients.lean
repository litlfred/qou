/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumTensorSquare.Paths
import Mathlib.RingTheory.Ideal.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The stable submodules of the tensor square

Let `p (q² + 1) = 1`. Every table is a combination of the vectors `sym x y`, `x ≤ y`, and `alt x y`,
`x < y`, with the coefficients `symCoeff` and `altCoeff`. A submodule is preserved by all raising
and lowering operators if and only if it consists of the tables whose `sym` coefficients lie in an
ideal `I` and whose `alt` coefficients lie in an ideal `J`.
-/

namespace MathlibExt.QuantumTensorSquare

variable {R : Type*} [CommRing R] {n : ℕ} (q : Rˣ) (p : R)

/-- The coefficient of `sym x y`. -/
def symCoeff (v : Fin n → Fin n → R) (x y : Fin n) : R :=
  if x = y then v x x else p * (q * v x y + v y x)

/-- The coefficient of `alt x y`. -/
def altCoeff (v : Fin n → Fin n → R) (x y : Fin n) : R := p * (v x y - q * v y x)

/-- The part of a table at the pair `x ≤ y`. -/
def part (v : Fin n → Fin n → R) (x y : Fin n) : Fin n → Fin n → R :=
  (if x ≤ y then symCoeff q p v x y • sym q x y else 0)
    + if x < y then altCoeff q p v x y • alt q x y else 0

variable {q p}

/-- Every table is the sum of its parts. -/
theorem eq_sum_part (hp : p * ((q : R) ^ 2 + 1) = 1) (v : Fin n → Fin n → R) :
    v = ∑ x, ∑ y, part q p v x y := by
  have split : ∀ x y, part q p v x y = (if x ≤ y then v x y • (e x y : Fin n → Fin n → R) else 0)
      + if x < y then v y x • e y x else 0 := by
    intro x y
    rcases lt_trichotomy x y with h | rfl | h
    · rw [part, if_pos h.le, if_pos h, if_pos h.le, if_pos h, symCoeff, altCoeff, sym, alt,
        if_neg h.ne, if_neg h.ne]
      funext u w
      simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      linear_combination (v x y * (e x y u w : R) + v y x * (e y x u w : R)) * hp
    · simp [part, symCoeff, sym]
    · simp [part, h.not_ge, h.not_gt]
  simp only [split, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun x y => if x < y then v y x • (e y x : Fin n → Fin n → R) else 0),
    ← Finset.sum_add_distrib]
  conv_lhs => rw [table_eq v]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun y _ => ?_
  rcases le_or_gt x y with h | h
  · rw [if_pos h, if_neg h.not_gt, add_zero]
  · rw [if_neg h.not_ge, if_pos h, zero_add]

/-- The tables with `sym` coefficients in `I` and `alt` coefficients in `J`. -/
def piece (q : Rˣ) (p : R) (I J : Ideal R) : Submodule R (Fin n → Fin n → R) where
  carrier := {v | (∀ x y, x ≤ y → symCoeff q p v x y ∈ I) ∧ ∀ x y, x < y → altCoeff q p v x y ∈ J}
  zero_mem' := ⟨fun x y _ => by simp [symCoeff], fun x y _ => by simp [altCoeff]⟩
  add_mem' {v w} hv hw := by
    refine ⟨fun x y h => ?_, fun x y h => ?_⟩
    · have : symCoeff q p (v + w) x y = symCoeff q p v x y + symCoeff q p w x y := by
        simp only [symCoeff, Pi.add_apply]; split_ifs <;> ring
      rw [this]; exact I.add_mem (hv.1 x y h) (hw.1 x y h)
    · have : altCoeff q p (v + w) x y = altCoeff q p v x y + altCoeff q p w x y := by
        simp only [altCoeff, Pi.add_apply]; ring
      rw [this]; exact J.add_mem (hv.2 x y h) (hw.2 x y h)
  smul_mem' c v hv := by
    refine ⟨fun x y h => ?_, fun x y h => ?_⟩
    · have : symCoeff q p (c • v) x y = c * symCoeff q p v x y := by
        simp only [symCoeff, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring
      rw [this]; exact I.mul_mem_left _ (hv.1 x y h)
    · have : altCoeff q p (c • v) x y = c * altCoeff q p v x y := by
        simp only [altCoeff, Pi.smul_apply, smul_eq_mul]; ring
      rw [this]; exact J.mul_mem_left _ (hv.2 x y h)

section Coefficients

variable (hp : p * ((q : R) ^ 2 + 1) = 1)

include hp

theorem symCoeff_sym {x y x' y' : Fin n} (h : x ≤ y) (h' : x' ≤ y') :
    symCoeff q p (sym q x y) x' y' = if x' = x ∧ y' = y then 1 else 0 := by
  rcases h.lt_or_eq with l | rfl <;> rcases h'.lt_or_eq with l' | rfl
  · by_cases c : x' = x ∧ y' = y
    · obtain ⟨rfl, rfl⟩ := c
      simp [symCoeff, sym, e, l.ne, l.ne']; linear_combination hp
    · have c' : ¬(x' = y ∧ y' = x) := fun t => by
        rw [t.1, t.2] at l'; exact absurd l' l.not_gt
      have c1 : ¬(y' = y ∧ x' = x) := fun t => c t.symm
      have c2 : ¬(y' = x ∧ x' = y) := fun t => c' t.symm
      simp [symCoeff, sym, e, l.ne, l'.ne, c, c', c1, c2]
  · have c : ¬(x' = x ∧ x' = y) := fun t => l.ne (t.1.symm.trans t.2)
    have c' : ¬(x' = y ∧ x' = x) := fun t => c t.symm
    simp [symCoeff, sym, e, l.ne, c, c']
  · have c : ¬(x' = x ∧ y' = x) := fun t => l'.ne (t.1.trans t.2.symm)
    have c' : ¬(y' = x ∧ x' = x) := fun t => c t.symm
    simp [symCoeff, sym, e, l'.ne, c, c']
  · simp [symCoeff, sym, e]

theorem altCoeff_alt {x y x' y' : Fin n} (h : x < y) (h' : x' < y') :
    altCoeff q p (alt q x y) x' y' = if x' = x ∧ y' = y then 1 else 0 := by
  by_cases c : x' = x ∧ y' = y
  · obtain ⟨rfl, rfl⟩ := c
    simp [altCoeff, alt, e, h.ne, h.ne']; linear_combination hp
  · have c' : ¬(x' = y ∧ y' = x) := fun t => by
      rw [t.1, t.2] at h'; exact absurd h' h.not_gt
    have c1 : ¬(y' = y ∧ x' = x) := fun t => c t.symm
    have c2 : ¬(y' = x ∧ x' = y) := fun t => c' t.symm
    simp [altCoeff, alt, e, c, c', c1, c2]

omit hp in
theorem altCoeff_sym {x y x' y' : Fin n} (h : x ≤ y) (h' : x' < y') :
    altCoeff q p (sym q x y) x' y' = 0 := by
  rcases h.lt_or_eq with l | rfl
  · by_cases c : x' = x ∧ y' = y
    · obtain ⟨rfl, rfl⟩ := c
      simp [altCoeff, sym, e, l.ne, l.ne']
    · have c' : ¬(x' = y ∧ y' = x) := fun t => by
        rw [t.1, t.2] at h'; exact absurd h' l.not_gt
      have c1 : ¬(y' = y ∧ x' = x) := fun t => c t.symm
      have c2 : ¬(y' = x ∧ x' = y) := fun t => c' t.symm
      simp [altCoeff, sym, e, l.ne, c, c', c1, c2]
  · have c : ¬(x' = x ∧ y' = x) := fun t => h'.ne (t.1.trans t.2.symm)
    have c' : ¬(y' = x ∧ x' = x) := fun t => c t.symm
    simp [altCoeff, sym, e, c, c']

omit hp in
theorem symCoeff_alt {x y x' y' : Fin n} (h : x < y) (h' : x' ≤ y') :
    symCoeff q p (alt q x y) x' y' = 0 := by
  rcases h'.lt_or_eq with l' | rfl
  · by_cases c : x' = x ∧ y' = y
    · obtain ⟨rfl, rfl⟩ := c
      simp [symCoeff, alt, e, h.ne, h.ne']
    · have c' : ¬(x' = y ∧ y' = x) := fun t => by
        rw [t.1, t.2] at l'; exact absurd l' h.not_gt
      have c1 : ¬(y' = y ∧ x' = x) := fun t => c t.symm
      have c2 : ¬(y' = x ∧ x' = y) := fun t => c' t.symm
      simp [symCoeff, alt, e, l'.ne, c, c', c1, c2]
  · have c : ¬(x' = x ∧ x' = y) := fun t => h.ne (t.1.symm.trans t.2)
    have c' : ¬(x' = y ∧ x' = x) := fun t => c t.symm
    simp [symCoeff, alt, e, c, c']

omit hp in
theorem sym_mem_piece (I J : Ideal R) {x y : Fin n} (h : x ≤ y) {c : R} (hc : c ∈ I) :
    c • sym q x y ∈ piece q p I J := by
  refine ⟨fun x' y' h' => ?_, fun x' y' h' => ?_⟩
  · have : symCoeff q p (c • sym q x y) x' y' = c * symCoeff q p (sym q x y) x' y' := by
      simp only [symCoeff, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring
    rw [this]; exact I.mul_mem_right _ hc
  · have : altCoeff q p (c • sym q x y) x' y' = c * altCoeff q p (sym q x y) x' y' := by
      simp only [altCoeff, Pi.smul_apply, smul_eq_mul]; ring
    rw [this, altCoeff_sym h h', mul_zero]; exact J.zero_mem

omit hp in
theorem alt_mem_piece (I J : Ideal R) {x y : Fin n} (h : x < y) {c : R} (hc : c ∈ J) :
    c • alt q x y ∈ piece q p I J := by
  refine ⟨fun x' y' h' => ?_, fun x' y' h' => ?_⟩
  · have : symCoeff q p (c • alt q x y) x' y' = c * symCoeff q p (alt q x y) x' y' := by
      simp only [symCoeff, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring
    rw [this, symCoeff_alt h h', mul_zero]; exact I.zero_mem
  · have : altCoeff q p (c • alt q x y) x' y' = c * altCoeff q p (alt q x y) x' y' := by
      simp only [altCoeff, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact J.mul_mem_right _ hc

end Coefficients

end MathlibExt.QuantumTensorSquare
