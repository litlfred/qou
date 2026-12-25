-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead

set_option autoImplicit false

/-!
# The word does not see the names of the strands, nor the scale of each half-plane

Two changes of an angular closed braid that do not move the link leave its word unchanged:

* **relabelling** the strands by `τ`: data `D (τ p) k` and permutation `τ⁻¹ σ τ`;
* **rescaling** the data on half-plane `k` by `c k > 0`: only the order of `Y` on a half-plane and
  the sign of `det2` enter the word.

## What is a THEOREM here

* `AngRead.word_relabel`, `AngRead.generic_relabel` — relabelling.
* `AngRead.word_scale`, `AngRead.generic_scale` — rescaling.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

section relabel

variable (τ : Equiv.Perm (Fin (m + 1)))

lemma next_relabel (p : Fin (m + 1)) (k : ℕ) :
    angDataNext M (τ.symm * σ * τ) (fun p k => D (τ p) k) p k = angDataNext M σ D (τ p) k := by
  unfold angDataNext; split_ifs <;> simp

lemma swaps_relabel (k : ℕ) (p q : Fin (m + 1)) :
    Swaps M (τ.symm * σ * τ) (fun p k => D (τ p) k) k p q ↔ Swaps M σ D k (τ p) (τ q) := by
  unfold Swaps; rw [next_relabel, next_relabel]

lemma rank_relabel (k : ℕ) (p : Fin (m + 1)) :
    rank (fun p k => D (τ p) k) k p = rank D k (τ p) := by
  unfold rank
  rw [← Finset.card_map τ.toEmbedding]
  congr 1; ext q
  simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
    Equiv.toEmbedding_apply]
  exact ⟨fun ⟨r, hr, e⟩ => e ▸ hr, fun hq => ⟨τ.symm q, by simpa using hq, by simp⟩⟩

theorem generic_relabel (hG : Generic M σ D) :
    Generic M (τ.symm * σ * τ) (fun p k => D (τ p) k) where
  inj k hk p q h := τ.injective (hG.inj k hk _ _ h)
  one k hk p q p' q' h h' := by
    rw [swaps_relabel] at h h'
    obtain ⟨e1, e2⟩ := hG.one k hk _ _ _ _ h h'
    exact ⟨τ.injective e1, τ.injective e2⟩

lemma letter_relabel (hG : Generic M σ D) {k : ℕ} (hk : k < M) :
    letter (M := M) (σ := τ.symm * σ * τ) (D := fun p k => D (τ p) k) k =
      letter (M := M) (σ := σ) (D := D) k := by
  by_cases h : ∃ p q, Swaps M (τ.symm * σ * τ) (fun p k => D (τ p) k) k p q
  · obtain ⟨p, q, hpq⟩ := h
    have hpq' := (swaps_relabel τ k p q).1 hpq
    rw [letter_of_swaps (generic_relabel τ hG) hk hpq, letter_of_swaps hG hk hpq']
    unfold innerOver
    rw [next_relabel, next_relabel]
    congr 2
    exact Fin.ext (rank_relabel τ k p)
  · push_neg at h
    rw [letter_of_not k h, letter_of_not]
    intro p q hpq
    exact h (τ.symm p) (τ.symm q) ((swaps_relabel τ k _ _).2 (by simpa using hpq))

/-- **Relabelling the strands does not change the word.** -/
theorem word_relabel (hG : Generic M σ D) :
    word M (τ.symm * σ * τ) (fun p k => D (τ p) k) = word M σ D := by
  unfold word
  exact List.filterMap_congr fun k hk => letter_relabel τ hG (List.mem_range.1 hk)

end relabel

section scale

variable (c : ℕ → 𝕜) (hc : ∀ k, k < M → 0 < c k)

/-- The data rescaled on each half-plane. -/
def scaleD (c : ℕ → 𝕜) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (p : Fin (m + 1)) (k : ℕ) : 𝕜 × 𝕜 :=
  c k • D p k

/-- The scale on the half-plane after sector `k`. -/
def cNext (M : ℕ) (c : ℕ → 𝕜) (k : ℕ) : 𝕜 := if k + 1 < M then c (k + 1) else c 0

lemma next_scale (p : Fin (m + 1)) (k : ℕ) :
    angDataNext M σ (scaleD c D) p k = cNext M c k • angDataNext M σ D p k := by
  unfold angDataNext cNext scaleD; split_ifs <;> rfl

include hc

lemma cNext_pos {k : ℕ} (hk : k < M) : 0 < cNext M c k := by
  unfold cNext; split_ifs with h
  · exact hc _ h
  · exact hc 0 (by omega)

lemma swaps_scale {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    Swaps M σ (scaleD c D) k p q ↔ Swaps M σ D k p q := by
  unfold Swaps
  rw [next_scale, next_scale]
  simp only [scaleD, Prod.smul_fst, smul_eq_mul]
  rw [mul_lt_mul_iff_of_pos_left (hc k hk), mul_lt_mul_iff_of_pos_left (cNext_pos c hc hk)]

lemma rank_scale {k : ℕ} (hk : k < M) (p : Fin (m + 1)) : rank (scaleD c D) k p = rank D k p := by
  unfold rank
  congr 1; ext q
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, scaleD, Prod.smul_fst, smul_eq_mul,
    Set.mem_setOf_eq]
  exact Iff.trans (Iff.of_eq (Set.mem_setOf_eq (a := q) (p := fun q => c k * (D p k).1 < c k * (D q k).1))) (mul_lt_mul_iff_of_pos_left (hc k hk))

theorem generic_scale (hG : Generic M σ D) : Generic M σ (scaleD c D) where
  inj k hk p q h := by
    simp only [scaleD, Prod.smul_fst, smul_eq_mul] at h
    exact hG.inj k hk p q (mul_left_cancel₀ (hc k hk).ne' h)
  one k hk p q p' q' h h' := by
    rw [swaps_scale c hc hk] at h h'
    exact hG.one k hk _ _ _ _ h h'

lemma innerOver_scale {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    innerOver M σ (scaleD c D) k p q = innerOver M σ D k p q := by
  unfold innerOver
  rw [next_scale, next_scale]
  have h1 := hc k hk
  have h2 := cNext_pos c hc hk
  simp only [scaleD, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, det2]
  congr 1
  apply propext
  have e : ∀ a b x y : 𝕜, (c k * a - c k * b) * (cNext M c k * x - cNext M c k * y) -
      0 = c k * cNext M c k * ((a - b) * (x - y)) := fun _ _ _ _ => by ring
  constructor <;> intro h
  · have := mul_pos h1 h2
    nlinarith [mul_pos this h]
  · nlinarith [mul_pos (mul_pos h1 h2) h]

lemma letter_scale (hG : Generic M σ D) {k : ℕ} (hk : k < M) :
    letter (M := M) (σ := σ) (D := scaleD c D) k = letter (M := M) (σ := σ) (D := D) k := by
  by_cases h : ∃ p q, Swaps M σ (scaleD c D) k p q
  · obtain ⟨p, q, hpq⟩ := h
    have hpq' := (swaps_scale c hc hk p q).1 hpq
    rw [letter_of_swaps (generic_scale c hc hG) hk hpq, letter_of_swaps hG hk hpq',
      innerOver_scale c hc hk]
    congr 2
    exact Fin.ext (rank_scale c hc hk p)
  · push_neg at h
    rw [letter_of_not k h, letter_of_not]
    intro p q hpq
    exact h p q ((swaps_scale c hc hk p q).2 hpq)

/-- **Rescaling the data on each half-plane does not change the word.** -/
theorem word_scale (hG : Generic M σ D) : word M σ (scaleD c D) = word M σ D := by
  unfold word
  exact List.filterMap_congr fun k hk => letter_scale c hc hG (List.mem_range.1 hk)

end scale

end AngRead

end QOU.MathlibExt.PL
