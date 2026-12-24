-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead

set_option autoImplicit false

/-!
# Inserting a half-plane does not change the word

Cut sector `k₀` of a generic angular closed braid at the parameter `t ∈ (0, 1)`: insert a new
half-plane after half-plane `k₀`, with data `(1 - t) • A + t • B` for the data `A` at the start
and `B` at the end of the sector. (This is the data of the points of the pieces on the new
half-plane, so the closed braid is the same link with flat vertices added.) When `Y` is injective
on the new half-plane, the refined braid is generic and reads the same word: the swap of the
sector falls in exactly one of the two new sectors, with the same rank of the inner strand and
the same sign, since `det2` is bilinear.

## What is a DEFINITION here

* `AngRead.insD M k₀ t σ D` — the data with a half-plane inserted after half-plane `k₀`.

## What is a THEOREM here

* `AngRead.letter_transport` — two sectors with the same data read the same letter.
* `AngRead.generic_insD` — the refined braid is generic.
* `AngRead.word_insD` — **the refined braid reads the same word.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

section transport

variable {M' : ℕ} {σ' : Equiv.Perm (Fin (m + 1))} {D' : Fin (m + 1) → ℕ → 𝕜 × 𝕜} {k k₂ : ℕ}
  (hA : ∀ p, D' p k = D p k₂) (hB : ∀ p, angDataNext M' σ' D' p k = angDataNext M σ D p k₂)
include hA hB

lemma swaps_transport (p q : Fin (m + 1)) : Swaps M' σ' D' k p q ↔ Swaps M σ D k₂ p q := by
  unfold Swaps; rw [hA, hA, hB, hB]

omit hB in
lemma rank_transport (p : Fin (m + 1)) : rank D' k p = rank D k₂ p := by
  unfold rank; simp only [hA]

lemma innerOver_transport (p q : Fin (m + 1)) :
    innerOver M' σ' D' k p q = innerOver M σ D k₂ p q := by
  unfold innerOver; rw [hA, hA, hB, hB]

/-- **Two sectors with the same data read the same letter.** -/
lemma letter_transport (hG : Generic M σ D) (hG' : Generic M' σ' D') (hk : k < M')
    (hk₂ : k₂ < M) :
    letter (M := M') (σ := σ') (D := D') k = letter (M := M) (σ := σ) (D := D) k₂ := by
  by_cases hs : ∃ p q, Swaps M' σ' D' k p q
  · obtain ⟨p, q, hpq⟩ := hs
    rw [letter_of_swaps hG' hk hpq,
      letter_of_swaps hG hk₂ ((swaps_transport hA hB p q).1 hpq), innerOver_transport hA hB]
    congr 3
    exact rank_transport hA p
  · rw [letter_of_not k fun p q hpq => hs ⟨p, q, hpq⟩,
      letter_of_not k₂ fun p q hpq => hs ⟨p, q, (swaps_transport hA hB p q).2 hpq⟩]

end transport

/-- **The data with a half-plane inserted** after half-plane `k₀`, at the parameter `t` of
sector `k₀`. -/
def insD (M k₀ : ℕ) (t : 𝕜) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (p : Fin (m + 1)) (k : ℕ) : 𝕜 × 𝕜 :=
  if k ≤ k₀ then D p k
  else if k = k₀ + 1 then (1 - t) • D p k₀ + t • angDataNext M σ D p k₀ else D p (k - 1)

section insert

variable {k₀ : ℕ} {t : 𝕜}

/-- The data on the inserted half-plane. -/
abbrev midD (M k₀ : ℕ) (t : 𝕜) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜)
    (p : Fin (m + 1)) : 𝕜 × 𝕜 :=
  (1 - t) • D p k₀ + t • angDataNext M σ D p k₀

lemma ins_le (p : Fin (m + 1)) {k : ℕ} (hk : k ≤ k₀) : insD M k₀ t σ D p k = D p k := by
  unfold insD; rw [if_pos hk]

lemma ins_mid (p : Fin (m + 1)) : insD M k₀ t σ D p (k₀ + 1) = midD M k₀ t σ D p := by
  unfold insD; rw [if_neg (by omega), if_pos rfl]

lemma ins_gt (p : Fin (m + 1)) {k : ℕ} (hk : k₀ + 1 < k) : insD M k₀ t σ D p k = D p (k - 1) := by
  unfold insD; rw [if_neg (by omega), if_neg (by omega)]

variable (hk₀ : k₀ < M)
include hk₀

lemma next_ins_lt (p : Fin (m + 1)) {k : ℕ} (hk : k < k₀) :
    angDataNext (M + 1) σ (insD M k₀ t σ D) p k = angDataNext M σ D p k := by
  unfold angDataNext; rw [if_pos (by omega), if_pos (by omega), ins_le p (by omega)]

lemma next_ins_k₀ (p : Fin (m + 1)) :
    angDataNext (M + 1) σ (insD M k₀ t σ D) p k₀ = midD M k₀ t σ D p := by
  unfold angDataNext; rw [if_pos (by omega), ins_mid]

lemma next_ins_mid (p : Fin (m + 1)) :
    angDataNext (M + 1) σ (insD M k₀ t σ D) p (k₀ + 1) = angDataNext M σ D p k₀ := by
  unfold angDataNext
  by_cases h : k₀ + 1 + 1 < M + 1
  · rw [if_pos h, if_pos (by omega), ins_gt p (by omega), Nat.add_sub_cancel]
  · rw [if_neg h, if_neg (by omega), ins_le _ (Nat.zero_le _)]

omit hk₀ in
lemma next_ins_gt (p : Fin (m + 1)) {k : ℕ} (hk : k₀ + 1 < k) (hkM : k < M + 1) :
    angDataNext (M + 1) σ (insD M k₀ t σ D) p k = angDataNext M σ D p (k - 1) := by
  unfold angDataNext
  by_cases h : k + 1 < M + 1
  · rw [if_pos h, if_pos (by omega), ins_gt p (by omega), show k + 1 - 1 = k - 1 + 1 by omega]
  · rw [if_neg h, if_neg (by omega), ins_le _ (Nat.zero_le _)]

/-! ### The two new sectors -/

lemma swaps_ins_k₀ (p q : Fin (m + 1)) : Swaps (M + 1) σ (insD M k₀ t σ D) k₀ p q ↔
    (D q k₀).1 < (D p k₀).1 ∧ (midD M k₀ t σ D p).1 < (midD M k₀ t σ D q).1 := by
  unfold Swaps; rw [ins_le p le_rfl, ins_le q le_rfl, next_ins_k₀ hk₀, next_ins_k₀ hk₀]

lemma swaps_ins_mid (p q : Fin (m + 1)) : Swaps (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q ↔
    (midD M k₀ t σ D q).1 < (midD M k₀ t σ D p).1 ∧
      (angDataNext M σ D p k₀).1 < (angDataNext M σ D q k₀).1 := by
  unfold Swaps; rw [ins_mid, ins_mid, next_ins_mid hk₀, next_ins_mid hk₀]

omit hk₀ in
lemma mid_fst (p : Fin (m + 1)) :
    (midD M k₀ t σ D p).1 = (1 - t) * (D p k₀).1 + t * (angDataNext M σ D p k₀).1 := by
  simp [midD]

lemma swaps_of_ins_k₀ (ht0 : 0 < t) (ht1 : t < 1) {p q : Fin (m + 1)}
    (h : Swaps (M + 1) σ (insD M k₀ t σ D) k₀ p q) : Swaps M σ D k₀ p q := by
  rw [swaps_ins_k₀ hk₀, mid_fst, mid_fst] at h
  refine ⟨h.1, ?_⟩
  by_contra hc; push_neg at hc
  nlinarith [mul_le_mul_of_nonneg_left (le_of_lt h.1) (by linarith : (0 : 𝕜) ≤ 1 - t),
    mul_le_mul_of_nonneg_left hc ht0.le]

lemma swaps_of_ins_mid (ht0 : 0 < t) (ht1 : t < 1) {p q : Fin (m + 1)}
    (h : Swaps (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q) : Swaps M σ D k₀ p q := by
  rw [swaps_ins_mid hk₀, mid_fst, mid_fst] at h
  refine ⟨?_, h.2⟩
  by_contra hc; push_neg at hc
  nlinarith [mul_le_mul_of_nonneg_left hc (by linarith : (0 : 𝕜) ≤ 1 - t),
    mul_le_mul_of_nonneg_left (le_of_lt h.2) ht0.le]

lemma ins_swaps_cases (hC : ∀ p q, (midD M k₀ t σ D p).1 = (midD M k₀ t σ D q).1 → p = q)
    {p q : Fin (m + 1)} (h : Swaps M σ D k₀ p q) :
    Swaps (M + 1) σ (insD M k₀ t σ D) k₀ p q ∨
      Swaps (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q := by
  rw [swaps_ins_k₀ hk₀, swaps_ins_mid hk₀]
  rcases lt_trichotomy (midD M k₀ t σ D p).1 (midD M k₀ t σ D q).1 with e | e | e
  · exact Or.inl ⟨h.1, e⟩
  · exact absurd (hC _ _ e) h.ne
  · exact Or.inr ⟨e, h.2⟩

lemma not_both {p q : Fin (m + 1)} (h1 : Swaps (M + 1) σ (insD M k₀ t σ D) k₀ p q)
    (h2 : Swaps (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q) : False := by
  rw [swaps_ins_k₀ hk₀] at h1; rw [swaps_ins_mid hk₀] at h2
  exact lt_asymm h1.2 h2.1

/-- **The refined braid is generic** when `Y` is injective on the new half-plane. -/
theorem generic_insD (hG : Generic M σ D) (ht0 : 0 < t) (ht1 : t < 1)
    (hC : ∀ p q, (midD M k₀ t σ D p).1 = (midD M k₀ t σ D q).1 → p = q) :
    Generic (M + 1) σ (insD M k₀ t σ D) where
  inj k hk p q e := by
    rcases lt_trichotomy k (k₀ + 1) with h | rfl | h
    · rw [ins_le p (by omega), ins_le q (by omega)] at e; exact hG.inj k (by omega) p q e
    · rw [ins_mid, ins_mid] at e; exact hC p q e
    · rw [ins_gt p h, ins_gt q h] at e; exact hG.inj (k - 1) (by omega) p q e
  one k hk p q p' q' h h' := by
    rcases lt_trichotomy k k₀ with hl | rfl | hl
    · have hA : ∀ r, insD M k₀ t σ D r k = D r k := fun r => ins_le r (by omega)
      have hB := fun r => next_ins_lt (t := t) (σ := σ) (D := D) hk₀ r hl
      rw [swaps_transport hA hB] at h h'
      exact hG.one k (by omega) _ _ _ _ h h'
    · exact hG.one k hk₀ _ _ _ _ (swaps_of_ins_k₀ hk₀ ht0 ht1 h)
        (swaps_of_ins_k₀ hk₀ ht0 ht1 h')
    · rcases lt_trichotomy k (k₀ + 1) with h2 | rfl | h2
      · omega
      · exact hG.one k₀ hk₀ _ _ _ _ (swaps_of_ins_mid hk₀ ht0 ht1 h)
          (swaps_of_ins_mid hk₀ ht0 ht1 h')
      · have hA : ∀ r, insD M k₀ t σ D r k = D r (k - 1) := fun r => ins_gt r h2
        have hB := fun r => next_ins_gt (t := t) (σ := σ) (D := D) r h2 hk
        rw [swaps_transport hA hB] at h h'
        exact hG.one (k - 1) (by omega) _ _ _ _ h h'

/-! ### The letters of the two new sectors -/

variable (hG : Generic M σ D) (ht0 : 0 < t) (ht1 : t < 1)
  (hC : ∀ p q, (midD M k₀ t σ D p).1 = (midD M k₀ t σ D q).1 → p = q)

include hG ht0 ht1 in
/-- The strands inside the inner strand of a swap in the second new sector are those inside it
at the start of the old sector. -/
lemma rank_ins_mid {p q : Fin (m + 1)} (h : Swaps (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q) :
    rank (insD M k₀ t σ D) (k₀ + 1) p = rank D k₀ p := by
  have hs := swaps_of_ins_mid hk₀ ht0 ht1 h
  have h' := (swaps_ins_mid hk₀ p q).1 h
  rw [mid_fst, mid_fst] at h'
  unfold rank
  simp only [ins_mid, mid_fst]
  congr 1; ext r
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  by_cases hrq : r = q
  · subst hrq
    constructor
    · intro e; exact absurd e (lt_asymm h'.1)
    · intro e; exact absurd e (lt_asymm hs.1)
  by_cases hrp : r = p
  · subst hrp; simp
  rcases lt_trichotomy (D p k₀).1 (D r k₀).1 with e | e | e
  · -- `r` does not swap inwards past `p`, so it stays outside
    have hB : (angDataNext M σ D p k₀).1 < (angDataNext M σ D r k₀).1 := by
      rcases lt_trichotomy (angDataNext M σ D p k₀).1 (angDataNext M σ D r k₀).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hk₀ f).symm hrp
      · exact absurd (hG.one k₀ hk₀ _ _ _ _ hs ⟨e, f⟩).1 (Ne.symm hrp)
    simp only [e, iff_true]
    nlinarith [mul_le_mul_of_nonneg_left e.le (by linarith : (0 : 𝕜) ≤ 1 - t),
      mul_lt_mul_of_pos_left hB ht0]
  · exact absurd (hG.inj k₀ hk₀ _ _ e).symm hrp
  · -- `p` does not swap outwards past `r`, so `r` stays inside
    have hB : (angDataNext M σ D r k₀).1 < (angDataNext M σ D p k₀).1 := by
      rcases lt_trichotomy (angDataNext M σ D r k₀).1 (angDataNext M σ D p k₀).1 with f | f | f
      · exact f
      · exact absurd (hG.next_inj hk₀ f) hrp
      · exact absurd (hG.one k₀ hk₀ _ _ _ _ hs ⟨e, f⟩).2 (Ne.symm hrq)
    simp only [lt_asymm e, iff_false, not_lt]
    nlinarith [mul_le_mul_of_nonneg_left e.le (by linarith : (0 : 𝕜) ≤ 1 - t),
      mul_lt_mul_of_pos_left hB ht0]

omit hk₀ in
include ht0 in
lemma innerOver_ins_k₀ (hk₀ : k₀ < M) (p q : Fin (m + 1)) :
    innerOver (M + 1) σ (insD M k₀ t σ D) k₀ p q = innerOver M σ D k₀ p q := by
  unfold innerOver
  rw [ins_le p le_rfl, ins_le q le_rfl, next_ins_k₀ hk₀, next_ins_k₀ hk₀]
  apply decide_eq_decide.2
  have e : ∀ a b : 𝕜 × 𝕜, det2 a b = a.1 * b.2 - a.2 * b.1 := fun _ _ => rfl
  simp only [e, midD, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

omit hk₀ in
include ht1 in
lemma innerOver_ins_mid (hk₀ : k₀ < M) (p q : Fin (m + 1)) :
    innerOver (M + 1) σ (insD M k₀ t σ D) (k₀ + 1) p q = innerOver M σ D k₀ p q := by
  unfold innerOver
  rw [ins_mid, ins_mid, next_ins_mid hk₀, next_ins_mid hk₀]
  apply decide_eq_decide.2
  have e : ∀ a b : 𝕜 × 𝕜, det2 a b = a.1 * b.2 - a.2 * b.1 := fun _ _ => rfl
  simp only [e, midD, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  have h1 : (0 : 𝕜) < 1 - t := by linarith
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

include hG ht0 ht1 hC in
/-- **The two new sectors read the letter of the old sector, and nothing.** -/
lemma letters_ins :
    (letter (M := M + 1) (σ := σ) (D := insD M k₀ t σ D) k₀ = letter (M := M) (σ := σ) (D := D) k₀ ∧
      letter (M := M + 1) (σ := σ) (D := insD M k₀ t σ D) (k₀ + 1) = none) ∨
    (letter (M := M + 1) (σ := σ) (D := insD M k₀ t σ D) k₀ = none ∧
      letter (M := M + 1) (σ := σ) (D := insD M k₀ t σ D) (k₀ + 1) =
        letter (M := M) (σ := σ) (D := D) k₀) := by
  have hG' := generic_insD hk₀ hG ht0 ht1 hC
  by_cases hs : ∃ p q, Swaps M σ D k₀ p q
  · obtain ⟨p, q, hpq⟩ := hs
    rcases ins_swaps_cases hk₀ hC hpq with h1 | h2
    · left
      refine ⟨?_, letter_of_not _ fun p' q' h' => ?_⟩
      · rw [letter_of_swaps hG' (by omega) h1, letter_of_swaps hG hk₀ hpq,
          innerOver_ins_k₀ ht0 hk₀]
        congr 3
        exact rank_transport (fun r => ins_le r le_rfl) p
      · obtain ⟨rfl, rfl⟩ := hG.one k₀ hk₀ _ _ _ _ hpq (swaps_of_ins_mid hk₀ ht0 ht1 h')
        exact not_both hk₀ h1 h'
    · right
      refine ⟨letter_of_not _ fun p' q' h' => ?_, ?_⟩
      · obtain ⟨rfl, rfl⟩ := hG.one k₀ hk₀ _ _ _ _ hpq (swaps_of_ins_k₀ hk₀ ht0 ht1 h')
        exact not_both hk₀ h' h2
      · rw [letter_of_swaps hG' (by omega) h2, letter_of_swaps hG hk₀ hpq,
          innerOver_ins_mid ht1 hk₀]
        congr 3
        exact rank_ins_mid hk₀ hG ht0 ht1 h2
  · have hn := letter_of_not (M := M) (σ := σ) (D := D) k₀ fun p q h => hs ⟨p, q, h⟩
    left
    refine ⟨?_, ?_⟩
    · rw [hn]; exact letter_of_not _ fun p q h => hs ⟨p, q, swaps_of_ins_k₀ hk₀ ht0 ht1 h⟩
    · exact letter_of_not _ fun p q h => hs ⟨p, q, swaps_of_ins_mid hk₀ ht0 ht1 h⟩

include hG ht0 ht1 hC in
/-- **Inserting a half-plane does not change the word.** -/
theorem word_insD : word (M + 1) σ (insD M k₀ t σ D) = word M σ D := by
  have hG' := generic_insD hk₀ hG ht0 ht1 hC
  set N := M - 1 - k₀ with hN
  have hr1 : List.range (M + 1) =
      List.range k₀ ++ (List.range 2 ++ (List.range N).map (2 + ·)).map (k₀ + ·) := by
    rw [← List.range_add, ← List.range_add]; congr 1; omega
  have hr2 : List.range M =
      List.range k₀ ++ (List.range 1 ++ (List.range N).map (1 + ·)).map (k₀ + ·) := by
    rw [← List.range_add, ← List.range_add]; congr 1; omega
  unfold word
  rw [hr1, hr2]
  simp only [List.map_append, List.map_map, List.filterMap_append, List.filterMap_map]
  congr 1
  · -- the sectors before
    refine List.filterMap_congr fun k hk => ?_
    have hk' := List.mem_range.1 hk
    exact letter_transport (fun r => ins_le r hk'.le)
      (fun r => next_ins_lt (t := t) (σ := σ) (D := D) hk₀ r hk') hG hG' (by omega) (by omega)
  congr 1
  · -- the two new sectors
    have e2 : List.range 2 = [0, 1] := rfl
    have e1 : List.range 1 = [0] := rfl
    rw [e2, e1]
    rcases letters_ins hk₀ hG ht0 ht1 hC with ⟨f1, f2⟩ | ⟨f1, f2⟩
    · simp only [List.filterMap_cons, List.filterMap_nil, Function.comp, add_zero, f1, f2]
    · simp only [List.filterMap_cons, List.filterMap_nil, Function.comp, add_zero, f1, f2]
  · -- the sectors after
    refine List.filterMap_congr fun i hi => ?_
    have hi' := List.mem_range.1 hi
    simp only [Function.comp]
    have hA : ∀ r, insD M k₀ t σ D r (k₀ + (2 + i)) = D r (k₀ + (1 + i)) := fun r => by
      rw [ins_gt r (by omega)]; congr 1; omega
    have hB : ∀ r, angDataNext (M + 1) σ (insD M k₀ t σ D) r (k₀ + (2 + i)) =
        angDataNext M σ D r (k₀ + (1 + i)) := fun r => by
      rw [next_ins_gt r (by omega) (by omega)]; congr 1; omega
    exact letter_transport hA hB hG hG' (by omega) (by omega)

end insert

end AngRead

end QOU.MathlibExt.PL
