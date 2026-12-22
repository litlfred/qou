/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Antidiag.Pi
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic

/-!
# Lexicographically minimal representations in a rational cone

Let `v : Fin n → W` be vectors of a rational vector space. A point of the cone they span has many representations `Σ aᵢ vᵢ` with `aᵢ ≥ 0`; exactly one of
them is lexicographically minimal. Whether a representation is minimal depends only on its support,
so the cone is a disjoint union of the open simplicial cones on the *good* supports.
-/

set_option autoImplicit false

namespace MathlibExt.LexMinimalCone

open Finset

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W]

/-- The first non-zero entry of `m` is negative. -/
def Neg (m : Fin n → ℚ) : Prop := ∃ i, m i < 0 ∧ ∀ j < i, m j = 0

theorem neg_trichotomy (m : Fin n → ℚ) : m = 0 ∨ Neg m ∨ Neg (-m) := by
  by_cases h : ∃ i, m i ≠ 0
  · right
    obtain ⟨i, hi, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Fin n)) {i | m i ≠ 0} h
    have h0 : ∀ j < i, m j = 0 := fun j hj => by
      by_contra hne; exact hmin j hne hj
    rcases lt_or_gt_of_ne hi with h | h
    · exact .inl ⟨i, h, h0⟩
    · exact .inr ⟨i, by simpa using h, fun j hj => by simp [h0 j hj]⟩
  · left; push_neg at h; exact funext h

theorem Neg.add {m m' : Fin n → ℚ} (h : Neg m) (h' : Neg m') : Neg (m + m') := by
  obtain ⟨i, hi, h0⟩ := h
  obtain ⟨i', hi', h0'⟩ := h'
  rcases lt_trichotomy i i' with hlt | rfl | hlt
  · exact ⟨i, by simpa [h0' i hlt] using hi, fun j hj => by simp [h0 j hj, h0' j (hj.trans hlt)]⟩
  · exact ⟨i, by simpa using add_neg hi hi', fun j hj => by simp [h0 j hj, h0' j hj]⟩
  · exact ⟨i', by simpa [h0 i' hlt] using hi', fun j hj => by simp [h0 j (hj.trans hlt), h0' j hj]⟩

theorem Neg.smul {m : Fin n → ℚ} (h : Neg m) {s : ℚ} (hs : 0 < s) : Neg (s • m) := by
  obtain ⟨i, hi, h0⟩ := h
  exact ⟨i, by simpa using mul_neg_of_pos_of_neg hs hi, fun j hj => by simp [h0 j hj]⟩

theorem not_neg_zero : ¬ Neg (0 : Fin n → ℚ) := fun ⟨_, h, _⟩ => lt_irrefl _ h

theorem Neg.asymm {m : Fin n → ℚ} (h : Neg m) : ¬ Neg (-m) := fun h' =>
  not_neg_zero (by simpa using h.add h')

/-- The combination `Σ aᵢ vᵢ`. -/
def comb (v : Fin n → W) (a : Fin n → ℚ) : W := ∑ i, a i • v i

theorem comb_add (v : Fin n → W) (a b : Fin n → ℚ) : comb v (a + b) = comb v a + comb v b := by
  simp [comb, add_smul, sum_add_distrib]

theorem comb_smul (v : Fin n → W) (s : ℚ) (a : Fin n → ℚ) : comb v (s • a) = s • comb v a := by
  simp [comb, mul_smul, smul_sum]

theorem comb_sub (v : Fin n → W) (a b : Fin n → ℚ) : comb v (a - b) = comb v a - comb v b := by
  simp [comb, sub_smul]

/-- The support of a coefficient vector. -/
def supp (a : Fin n → ℚ) : Finset (Fin n) := univ.filter fun i => a i ≠ 0

@[simp] theorem mem_supp {a : Fin n → ℚ} {i : Fin n} : i ∈ supp a ↔ a i ≠ 0 := by simp [supp]

/-- `F` is good: no lexicographically negative relation is non-negative outside `F`. -/
def Good (v : Fin n → W) (F : Finset (Fin n)) : Prop :=
  ∀ m : Fin n → ℚ, comb v m = 0 → (∀ i ∉ F, 0 ≤ m i) → ¬ Neg m

/-- The vectors of a good set satisfy no relation. -/
theorem Good.eq_zero {v : Fin n → W} {F : Finset (Fin n)} (hF : Good v F) {m : Fin n → ℚ}
    (hm : comb v m = 0) (h0 : ∀ i ∉ F, m i = 0) : m = 0 := by
  rcases neg_trichotomy m with h | h | h
  · exact h
  · exact absurd h (hF m hm fun i hi => (h0 i hi).ge)
  · refine absurd h (hF (-m) ?_ fun i hi => by simp [h0 i hi])
    rw [← neg_one_smul ℚ m, comb_smul, hm, smul_zero]

/-- **Uniqueness.** Two non-negative representations with good supports agree. -/
theorem eq_of_good {v : Fin n → W} {a b : Fin n → ℚ} (ha : ∀ i, 0 ≤ a i) (hb : ∀ i, 0 ≤ b i)
    (hab : comb v a = comb v b) (hga : Good v (supp a)) (hgb : Good v (supp b)) : a = b := by
  have h1 : ¬ Neg (b - a) := hga _ (by rw [comb_sub, hab, sub_self]) fun i hi => by
    have : a i = 0 := by simpa using hi
    simpa [this] using hb i
  have h2 : ¬ Neg (a - b) := hgb _ (by rw [comb_sub, hab, sub_self]) fun i hi => by
    have : b i = 0 := by simpa using hi
    simpa [this] using ha i
  rcases neg_trichotomy (b - a) with h | h | h
  · exact (sub_eq_zero.1 h).symm
  · exact absurd h h1
  · exact absurd (by simpa using h) h2

/-- Moving along a negative relation supported in `supp a` until an entry vanishes. -/
theorem exists_shrink {a m : Fin n → ℚ} (ha : ∀ i, 0 ≤ a i)
    (hs : ∀ i, a i = 0 → 0 ≤ m i) (hne : Neg m) :
    ∃ s : ℚ, 0 < s ∧ (∀ i, 0 ≤ a i + s * m i) ∧ ∃ i, a i ≠ 0 ∧ a i + s * m i = 0 := by
  obtain ⟨k, hk, -⟩ := hne
  obtain ⟨i, hi, hmin⟩ := exists_min_image (univ.filter fun i => m i < 0) (fun i => a i / -m i)
    ⟨k, by simpa using hk⟩
  have hi : m i < 0 := by simpa using hi
  have hai : 0 < a i := lt_of_le_of_ne (ha i) fun e => absurd (hs i e.symm) (not_le.2 hi)
  refine ⟨a i / -m i, div_pos hai (neg_pos.2 hi), fun j => ?_, i, hai.ne', ?_⟩
  · rcases lt_or_ge (m j) 0 with hj | hj
    · have := hmin j (by simpa using hj)
      rw [le_div_iff₀ (neg_pos.2 hj)] at this
      linarith
    · exact add_nonneg (ha j) (mul_nonneg (div_pos hai (neg_pos.2 hi)).le hj)
  · have : m i ≠ 0 := hi.ne
    rw [div_neg, neg_mul, div_mul_cancel₀ _ this, add_neg_cancel]

/-- Every representation is lexicographically above one with independent support. -/
theorem exists_independent (v : Fin n → W) (N : ℕ) : ∀ a : Fin n → ℚ, (supp a).card ≤ N → (∀ i, 0 ≤ a i) →
    ∃ b : Fin n → ℚ, (∀ i, 0 ≤ b i) ∧ comb v b = comb v a ∧ (b = a ∨ Neg (b - a)) ∧
      ∀ m : Fin n → ℚ, comb v m = 0 → (∀ i ∉ supp b, m i = 0) → m = 0 := by
  induction N with
  | zero =>
    intro a hc ha
    have he : supp a = ∅ := card_eq_zero.1 (Nat.le_zero.1 hc)
    exact ⟨a, ha, rfl, .inl rfl, fun m _ h0 => funext fun i => h0 i (by simp [he])⟩
  | succ N ih =>
    intro a hc ha
    by_cases hind : ∀ m : Fin n → ℚ, comb v m = 0 → (∀ i ∉ supp a, m i = 0) → m = 0
    · exact ⟨a, ha, rfl, .inl rfl, hind⟩
    push_neg at hind
    obtain ⟨m, hm, h0, hne⟩ := hind
    obtain ⟨m, hm, h0, hneg⟩ : ∃ m : Fin n → ℚ, comb v m = 0 ∧ (∀ i ∉ supp a, m i = 0) ∧ Neg m := by
      rcases neg_trichotomy m with h | h | h
      · exact absurd h hne
      · exact ⟨m, hm, h0, h⟩
      · refine ⟨-m, ?_, fun i hi => by simp [h0 i hi], h⟩
        rw [← neg_one_smul ℚ m, comb_smul, hm, smul_zero]
    obtain ⟨s, hs, hpos, i, hai, hi⟩ := exists_shrink ha
      (fun i hi => (h0 i (by simpa using hi)).ge) hneg
    have hsub : supp (a + s • m) ⊆ (supp a).erase i := fun j hj => by
      rw [mem_supp] at hj
      refine mem_erase.2 ⟨fun e => hj (by simpa [e] using hi), ?_⟩
      by_contra hja
      have h1 : a j = 0 := by simpa using hja
      exact hj (by simp [h1, h0 j hja])
    have hcard : (supp (a + s • m)).card ≤ N := by
      have := card_le_card hsub
      rw [card_erase_of_mem (mem_supp.2 hai)] at this
      omega
    obtain ⟨b, hb, hbc, hlt, hbi⟩ := ih (a + s • m) hcard (by simpa using hpos)
    refine ⟨b, hb, by rw [hbc, comb_add, comb_smul, hm, smul_zero, add_zero], .inr ?_, hbi⟩
    have hsm : Neg (s • m) := hneg.smul hs
    rcases hlt with rfl | hlt
    · simpa using hsm
    · have := hlt.add hsm
      rwa [show b - (a + s • m) + s • m = b - a by abel] at this

/-- **Existence.** Every point of the cone has a non-negative representation with good support. -/
theorem exists_good (v : Fin n → W) (a : Fin n → ℚ) (ha : ∀ i, 0 ≤ a i) :
    ∃ b : Fin n → ℚ, (∀ i, 0 ≤ b i) ∧ comb v b = comb v a ∧ Good v (supp b) := by
  let B : Set (Fin n → ℚ) := {b | (∀ i, 0 ≤ b i) ∧ comb v b = comb v a ∧
    ∀ m : Fin n → ℚ, comb v m = 0 → (∀ i ∉ supp b, m i = 0) → m = 0}
  have hfin : B.Finite := by
    refine Set.Finite.of_finite_image (f := supp) (Set.toFinite _) fun b hb c hc hbc => ?_
    refine sub_eq_zero.1 (hb.2.2 (b - c) (by rw [comb_sub, hb.2.1, hc.2.1, sub_self]) fun i hi => ?_)
    have h1 : b i = 0 := by simpa using hi
    have h2 : c i = 0 := by simpa using fun h => hi (hbc ▸ mem_supp.2 h)
    simp [h1, h2]
  have hne : B.Nonempty := by
    obtain ⟨b, hb, hbc, -, hbi⟩ := exists_independent v _ a le_rfl ha
    exact ⟨b, hb, hbc, hbi⟩
  let r : (Fin n → ℚ) → (Fin n → ℚ) → Prop := fun b c => Neg (b - c)
  have : IsStrictOrder (Fin n → ℚ) r :=
    { irrefl := fun b hb => not_neg_zero (by simpa [r] using hb)
      trans := fun b c d h1 h2 => by simpa [r] using Neg.add h1 h2 }
  obtain ⟨b, hbB, hmin⟩ : ∃ b ∈ B, ∀ c ∈ B, ¬ r c b := by
    have hwf := hfin.wellFoundedOn (r := r)
    obtain ⟨x, -, hx⟩ := WellFounded.has_min hwf Set.univ
      ⟨⟨hne.some, hne.some_mem⟩, trivial⟩
    exact ⟨x.1, x.2, fun c hc => hx ⟨c, hc⟩ trivial⟩
  refine ⟨b, hbB.1, hbB.2.1, fun m hm h0 hneg => ?_⟩
  obtain ⟨s, hs, hpos, -⟩ := exists_shrink hbB.1
    (fun i hi => h0 i (by simpa using hi)) hneg
  obtain ⟨c, hc, hcc, hlt, hci⟩ := exists_independent v _ (b + s • m) le_rfl (by simpa using hpos)
  refine hmin c ⟨hc, ?_, hci⟩ ?_
  · rw [hcc, comb_add, comb_smul, hm, smul_zero, add_zero, hbB.2.1]
  · have hsm : Neg (s • m) := hneg.smul hs
    rcases hlt with rfl | hlt
    · simpa [r] using hsm
    · have := hlt.add hsm
      rwa [show c - (b + s • m) + s • m = c - b by abel] at this

end MathlibExt.LexMinimalCone
