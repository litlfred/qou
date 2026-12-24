-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead
import BraidKnotOctonion.Topology.PL.Braiding.BridgeRotate

set_option autoImplicit false

/-!
# Reading from another start page

Starting the passes of an angular closed braid at half-plane `j` instead of `0`
(`Bridge.rotV M j σ D`) renames sector `k` to sector `k + j` (or `k + j - M`, with the strands
relabelled by `σ`). Ranks, swaps and signs are unchanged, so the word read from page `j` is the
word read from page `0` cut at the letters of the sectors before `j` and put back in the other
order: `u ++ v` becomes `v ++ u`, a conjugate.

## What is a THEOREM here

* `AngRead.rot_next` — the data after a sector of the rotated braid.
* `AngRead.generic_rotV` — the rotated braid is generic when the braid is.
* `AngRead.word_rotV` — **the word read from page `j` is the rotation of the word read from page
  `0`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

open Bridge

variable {m M j : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- The sector of the original braid that sector `k` of the rotated braid is. -/
def sh (M j k : ℕ) : ℕ := if k + j < M then k + j else k + j - M

/-- The relabelling of strands in sector `k` of the rotated braid. -/
def tw (M j : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (k : ℕ) : Equiv.Perm (Fin (m + 1)) :=
  if k + j < M then 1 else σ

lemma rot_data (p : Fin (m + 1)) (k : ℕ) : rotV M j σ D p k = D (tw M j σ k p) (sh M j k) := by
  unfold rotV tw sh; split_ifs <;> rfl

lemma rot_next (hj : j < M) (p : Fin (m + 1)) {k : ℕ} (hk : k < M) :
    angDataNext M σ (rotV M j σ D) p k = angDataNext M σ D (tw M j σ k p) (sh M j k) := by
  unfold angDataNext rotV tw sh
  by_cases h1 : k + j < M <;> by_cases h2 : k + 1 < M <;> simp only [h1, h2, if_true, if_false,
    Equiv.Perm.coe_one, id]
  · by_cases h3 : k + 1 + j < M
    · rw [if_pos h3, if_pos (by omega)]; congr 1; omega
    · rw [if_neg h3, if_neg (by omega)]; congr 1; omega
  · have : j = 0 := by omega
    subst this; rw [if_pos (by omega), if_neg (by omega)]
  · rw [if_neg (by omega), if_pos (by omega)]; congr 1; omega
  · rw [if_pos (by omega), if_pos (by omega)]; congr 1; omega

lemma sh_lt (hj : j < M) {k : ℕ} (hk : k < M) : sh M j k < M := by unfold sh; split_ifs <;> omega

lemma swaps_rot (hj : j < M) {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    Swaps M σ (rotV M j σ D) k p q ↔ Swaps M σ D (sh M j k) (tw M j σ k p) (tw M j σ k q) := by
  unfold Swaps; rw [rot_data, rot_data, rot_next hj p hk, rot_next hj q hk]

lemma rank_rot (k : ℕ) (p : Fin (m + 1)) :
    rank (rotV M j σ D) k p = rank D (sh M j k) (tw M j σ k p) := by
  unfold rank
  simp only [rot_data]
  rw [← Finset.card_map (tw M j σ k).toEmbedding]
  congr 1; ext q
  simp only [Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and,
    Equiv.toEmbedding_apply]
  constructor
  · rintro ⟨r, hr, rfl⟩; exact hr
  · intro hq; exact ⟨(tw M j σ k).symm q, by simpa using hq, by simp⟩

lemma innerOver_rot (hj : j < M) {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    innerOver M σ (rotV M j σ D) k p q = innerOver M σ D (sh M j k) (tw M j σ k p) (tw M j σ k q) := by
  unfold innerOver; rw [rot_data, rot_data, rot_next hj p hk, rot_next hj q hk]

/-- **The rotated braid is generic when the braid is.** -/
theorem generic_rotV (hj : j < M) (hG : Generic M σ D) : Generic M σ (rotV M j σ D) where
  inj k hk p q h := by
    rw [rot_data, rot_data] at h
    exact (tw M j σ k).injective (hG.inj _ (sh_lt hj hk) _ _ h)
  one k hk p q p' q' h h' := by
    rw [swaps_rot hj hk] at h h'
    obtain ⟨e1, e2⟩ := hG.one _ (sh_lt hj hk) _ _ _ _ h h'
    exact ⟨(tw M j σ k).injective e1, (tw M j σ k).injective e2⟩

lemma letter_rot (hj : j < M) (hG : Generic M σ D) {k : ℕ} (hk : k < M) :
    letter (M := M) (σ := σ) (D := rotV M j σ D) k = letter (M := M) (σ := σ) (D := D) (sh M j k) := by
  by_cases h : ∃ p q, Swaps M σ (rotV M j σ D) k p q
  · obtain ⟨p, q, hpq⟩ := h
    have hpq' := (swaps_rot hj hk p q).1 hpq
    rw [letter_of_swaps (generic_rotV hj hG) hk hpq, letter_of_swaps hG (sh_lt hj hk) hpq',
      innerOver_rot hj hk]
    congr 2
    exact Fin.ext (rank_rot k p)
  · push_neg at h
    rw [letter_of_not k h, letter_of_not]
    intro p q hpq
    have := (swaps_rot (σ := σ) (D := D) hj hk ((tw M j σ k).symm p) ((tw M j σ k).symm q)).2
      (by simpa using hpq)
    exact h _ _ this

/-- **The word read from page `j`** is the word of sectors `j, …, M - 1` followed by the word of
sectors `0, …, j - 1`. -/
theorem word_rotV (hj : j < M) (hG : Generic M σ D) :
    word M σ (rotV M j σ D) =
      (List.range' j (M - j)).filterMap (letter (M := M) (σ := σ) (D := D)) ++
        (List.range j).filterMap (letter (M := M) (σ := σ) (D := D)) := by
  unfold word
  rw [List.filterMap_congr (fun k hk => letter_rot hj hG (List.mem_range.1 hk))]
  have e0 : (List.range M).filterMap (fun k => letter (M := M) (σ := σ) (D := D) (sh M j k)) =
      ((List.range M).map (sh M j)).filterMap (letter (M := M) (σ := σ) (D := D)) := by
    rw [List.filterMap_map]; rfl
  rw [e0]
  have e : (List.range M).map (sh M j) = List.range' j (M - j) ++ List.range j := by
    refine List.ext_getElem (by simp; omega) fun i h1 h2 => ?_
    simp only [List.length_map, List.length_range] at h1
    simp only [List.getElem_map, List.getElem_range, sh]
    rw [List.getElem_append]
    split_ifs with c1 c2 c2
    · simp; omega
    · simp at c2; omega
    · simp at c2; omega
    · simp; omega
  rw [e, List.filterMap_append]

/-- The word read from page `0`, cut at page `j`. -/
lemma word_split (hj : j ≤ M) :
    word M σ D = (List.range j).filterMap (letter (M := M) (σ := σ) (D := D)) ++
      (List.range' j (M - j)).filterMap (letter (M := M) (σ := σ) (D := D)) := by
  have hr : List.range M = List.range j ++ List.range' j (M - j) := by
    rw [List.range'_eq_map_range, ← List.range_add]; congr 1; omega
  unfold word
  rw [hr, List.filterMap_append]

end AngRead

end QOU.MathlibExt.PL
