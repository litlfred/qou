-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.Reads
import BraidKnotOctonion.Topology.PL.Braiding.AngularRotate
import BraidKnotOctonion.Topology.PL.Braiding.AngularRelabel
import BraidKnotOctonion.Topology.PL.Braiding.PassMatch

set_option autoImplicit false

/-!
# Two readings of one link give conjugate words

If a polygonal link reads the words `l` and `l'` (`Reads`), then `l = u ++ v` and `l' = v ++ u`
for some words `u`, `v`: the two words are cyclic rotations of each other, so their closures are
the same closed braid.

The proof: the vertices of an angular closed braid lie on the rays of its directions, one ray per
half-plane, and distinct half-planes have distinct rays (`SectorsDisjoint`). So the half-planes of
two readings of one link match (`passMatch`): the second reading is the first started at some
half-plane `j`, with its strands relabelled and each half-plane rescaled. None of these changes
the word except the rotation by `j` (`word_rotV`, `word_relabel`, `word_scale`).

## What is a THEOREM here

* `AngRead.word_congr` — the word sees only the data on the half-planes `k < M`.
* `angVert_eq_smul` — two equal vertices have proportional data and directions.
* `Reads.rotate` — two readings of one link give words that are rotations of each other.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Bridge (rotV)

namespace AngRead

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D D' : Fin (m + 1) → ℕ → ℝ × ℝ}

section congr

variable (h : ∀ p k, k < M → D' p k = D p k)
include h

lemma next_congr (p : Fin (m + 1)) {k : ℕ} (hk : k < M) :
    angDataNext M σ D' p k = angDataNext M σ D p k := by
  unfold angDataNext
  split_ifs with h1
  · exact h _ _ h1
  · exact h _ _ (by omega)

lemma swaps_congr {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    Swaps M σ D' k p q ↔ Swaps M σ D k p q := by
  unfold Swaps; rw [h p k hk, h q k hk, next_congr h p hk, next_congr h q hk]

lemma rank_congr {k : ℕ} (hk : k < M) (p : Fin (m + 1)) : rank D' k p = rank D k p := by
  have h' : ∀ q, D' q k = D q k := fun q => h q k hk
  unfold rank; simp only [h']

lemma innerOver_congr {k : ℕ} (hk : k < M) (p q : Fin (m + 1)) :
    innerOver M σ D' k p q = innerOver M σ D k p q := by
  unfold innerOver; rw [h p k hk, h q k hk, next_congr h p hk, next_congr h q hk]

theorem generic_congr (hG : Generic M σ D) : Generic M σ D' where
  inj k hk p q e := by rw [h p k hk, h q k hk] at e; exact hG.inj k hk p q e
  one k hk p q p' q' e e' := by
    rw [swaps_congr h hk] at e e'
    exact hG.one k hk _ _ _ _ e e'

lemma letter_congr (hG : Generic M σ D) {k : ℕ} (hk : k < M) :
    letter (M := M) (σ := σ) (D := D') k = letter (M := M) (σ := σ) (D := D) k := by
  by_cases hs : ∃ p q, Swaps M σ D' k p q
  · obtain ⟨p, q, hpq⟩ := hs
    rw [letter_of_swaps (generic_congr h hG) hk hpq,
      letter_of_swaps hG hk ((swaps_congr h hk p q).1 hpq), innerOver_congr h hk]
    congr 3
    exact rank_congr h hk p
  · rw [letter_of_not k fun p q hpq => hs ⟨p, q, hpq⟩,
      letter_of_not k fun p q hpq => hs ⟨p, q, (swaps_congr h hk p q).2 hpq⟩]

/-- **The word sees only the data on the half-planes `k < M`.** -/
theorem word_congr (hG : Generic M σ D) : word M σ D' = word M σ D := by
  unfold word
  exact List.filterMap_congr fun k hk => letter_congr h hG (List.mem_range.1 hk)

end congr

end AngRead

/-- **Two equal vertices have proportional data and directions.** -/
lemma angVert_eq_smul {n n' : ℕ} {d d' : ℕ → ℝ × ℝ} {D : Fin n → ℕ → ℝ × ℝ}
    {D' : Fin n' → ℕ → ℝ × ℝ} {p : Fin n} {q : Fin n'} {k l : ℕ}
    (e : angVert d D p k = angVert d' D' q l) (h1 : 0 < (D p k).1) (h2 : 0 < (D' q l).1) :
    D p k = ((D p k).1 * (D' q l).1⁻¹) • D' q l ∧ d k = ((D p k).1 * (D' q l).1⁻¹) • d' l := by
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  have e2 := congrFun e 2
  simp only [angVert, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at e0 e1 e2
  have key : ∀ a b : ℝ, (D p k).1⁻¹ * a = (D' q l).1⁻¹ * b →
      a = (D p k).1 * (D' q l).1⁻¹ * b := fun a b hab => by
      calc a = (D p k).1 * ((D p k).1⁻¹ * a) := by rw [← mul_assoc, mul_inv_cancel₀ h1.ne', one_mul]
        _ = (D p k).1 * (D' q l).1⁻¹ * b := by rw [hab]; ring
  refine ⟨Prod.ext ?_ ?_, Prod.ext ?_ ?_⟩
  · simp only [Prod.smul_fst, smul_eq_mul]; rw [mul_assoc, inv_mul_cancel₀ h2.ne', mul_one]
  · exact key _ _ e2
  · exact key _ _ e0
  · exact key _ _ e1

lemma sectors_eq {M : ℕ} {d : ℕ → ℝ × ℝ} (hS : SectorsDisjoint M d) {k l : ℕ} (hk : k < M)
    (hl : l < M) {α β : ℝ} (hα : 0 < α) (hβ : 0 < β) (e : α • d k = β • d l) : k = l :=
  hS k l hk hl α 0 β 0 hα le_rfl hβ le_rfl (by simpa using e)

lemma ne_zero_of_det2_pos {a b : ℝ × ℝ} (h : 0 < det2 a b) : a ≠ 0 := by
  rintro rfl; simp [det2] at h

open AngRead in
/-- **Two readings of one link give words that are rotations of each other.** -/
theorem Reads.rotate {L : PolygonalLink ℝ (Fin 3 → ℝ)} {m : ℕ} {l l' : List (Fin m × Bool)}
    (hl : Reads L l) (hl' : Reads L l') : ∃ u v, l = u ++ v ∧ l' = v ++ u := by
  obtain ⟨M, hM, σ, d, D, hI, hY, hdet, hS, hG, hL, rfl⟩ := hl
  obtain ⟨M', hM', σ', d', D', hI', hY', hdet', hS', hG', hL', rfl⟩ := hl'
  have hE := hL.symm.trans hL'
  have hpos : ∀ {a b : ℝ}, 0 < a → 0 < b → 0 < a * b⁻¹ := fun ha hb => mul_pos ha (inv_pos.2 hb)
  obtain ⟨rfl, j, hj, τ, rfl, hV⟩ := passMatch (Nat.succ_pos m) hM hM' hI hI' hE
    (fun p q a b k l k' hk hl hk' e1 e2 => by
      have r1 := (angVert_eq_smul e1 (hY' _ _ hk') (hY _ _ hk)).2
      have r2 := (angVert_eq_smul e2 (hY' _ _ hk') (hY _ _ hl)).2
      exact sectors_eq hS hk hl (hpos (hY' _ _ hk') (hY _ _ hk))
        (hpos (hY' _ _ hk') (hY _ _ hl)) (r1.symm.trans r2))
    (fun p q a b k k' l' hk hk' hl' e1 e2 => by
      have r1 := (angVert_eq_smul e1.symm (hY _ _ hk) (hY' _ _ hk')).2
      have r2 := (angVert_eq_smul e2.symm (hY _ _ hk) (hY' _ _ hl')).2
      exact sectors_eq hS' hk' hl' (hpos (hY _ _ hk) (hY' _ _ hk'))
        (hpos (hY _ _ hk) (hY' _ _ hl')) (r1.symm.trans r2))
  -- the data of the second reading is the rescaled, relabelled, rotated data of the first
  have hrot : ∀ p k, rotV M' j σ (angVert d D) p k =
      angVert d D (AngRead.tw M' j σ k p) (AngRead.sh M' j k) :=
    fun p k => by unfold rotV AngRead.tw AngRead.sh; split_ifs <;> rfl
  let f : Fin (m + 1) → ℕ → ℝ := fun p k =>
    (D' p k).1 * (D (AngRead.tw M' j σ k (τ p)) (AngRead.sh M' j k)).1⁻¹
  have hf : ∀ p k, k < M' → D' p k = f p k • rotV M' j σ D (τ p) k ∧
      d' k = f p k • d (AngRead.sh M' j k) := fun p k hk => by
    have e := (hV p k hk).trans (hrot _ _)
    rw [rot_data]
    exact angVert_eq_smul e (hY' _ _ hk) (hY _ _ (sh_lt hj hk))
  let c : ℕ → ℝ := f 0
  have hc : ∀ k, k < M' → 0 < c k := fun k hk => hpos (hY' _ _ hk) (hY _ _ (sh_lt hj hk))
  have hfc : ∀ p k, k < M' → f p k = c k := fun p k hk =>
    smul_left_injective ℝ (ne_zero_of_det2_pos (hdet _ (sh_lt hj hk)))
      ((hf p k hk).2.symm.trans (hf 0 k hk).2)
  have hD : ∀ p k, k < M' →
      D' p k = scaleD c (fun p k => rotV M' j σ D (τ p) k) p k := fun p k hk => by
    rw [(hf p k hk).1, hfc p k hk]; rfl
  have hG1 := generic_rotV hj hG
  have hG2 := generic_relabel τ hG1
  rw [word_congr hD (generic_scale c hc hG2), word_scale c hc hG2, word_relabel τ hG1,
    word_rotV hj hG, word_split hj.le]
  exact ⟨_, _, rfl, rfl⟩

end QOU.MathlibExt.PL
