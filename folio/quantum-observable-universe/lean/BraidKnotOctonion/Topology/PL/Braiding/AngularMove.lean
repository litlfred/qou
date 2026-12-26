-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorRelabel
import BraidKnotOctonion.Topology.PL.Braiding.AngularEvents
import BraidKnotOctonion.Topology.PL.Markov.Generic

set_option autoImplicit false

/-!
# Moving one vertex of an angular closed braid

Two data `D₀`, `D₁` of an angular closed braid differ at one vertex: strand `p` on half-plane `k`.
Along the segment from `D₀` to `D₁` no two strands of a sector meet (`SlabDistinct`), and both ends
are in general position. The word read at either end is, sector by sector, the word of the sorted
swaps of each sector (`word_sectors`). Only the two sectors on either side of half-plane `k` change,
and the move theorem for two sectors (`Sec.move_word`) relates their words. When `k = 0` the two
sectors are the last and the first: the last sees half-plane `0` with its strands renamed by `σ`,
so it is renamed back (`Sec.word_rl`) and the word is read from the last sector.

## What is a THEOREM here

* `AngRead.word_sectors` — the word of a cut braid is the word of the sorted swaps of its sectors.
* `AngRead.move_vertex_rel` — **the words read at the two ends of the move are, after a rotation,
  related by braid relations.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace AngRead

open Set Sec

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))}

/-- Half-plane `i` of the data. -/
def hp (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (i : ℕ) : Fin (m + 1) → 𝕜 × 𝕜 := fun q => D q i

/-- The half-plane after sector `i`. -/
def hpN (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (D : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (i : ℕ) :
    Fin (m + 1) → 𝕜 × 𝕜 := fun q => angDataNext M σ D q i

variable {D : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

lemma hpN_of_lt {i : ℕ} (h : i + 1 < M) : hpN M σ D i = hp D (i + 1) := by
  funext q; simp [hpN, hp, angDataNext, h]

lemma hpN_last {i : ℕ} (h : ¬ i + 1 < M) : hpN M σ D i = rl σ (hp D 0) := by
  funext q; simp [hpN, hp, angDataNext, h, rl]

lemma swaps_iff {i : ℕ} (x : Pr m) : Swaps M σ D i x.1 x.2 ↔ SW (hp D i) (hpN M σ D i) x := by
  unfold Swaps SW dd hp hpN
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

lemma evLetter_eq (i : ℕ) : evLetter M σ D i = ltr (hp D i) (hpN M σ D i) := rfl

/-- **A sector of data in general position is in general position.** -/
lemma gen_of (hG : InGeneral M σ D) {i : ℕ} (hi : i < M) : Gen (hp D i) (hpN M σ D i) where
  startA := hG.start i hi
  startB p q hpq := by
    unfold hpN angDataNext
    split_ifs with h
    · exact hG.start (i + 1) h p q hpq
    · exact hG.start 0 (by omega) _ _ (σ.injective.ne hpq)
  height := hG.height i hi
  pairs x y h1 h2 h3 h4 := hG.pairs i hi x.1 x.2 y.1 y.2 h1 h2 h3 h4

section cut

variable {N : ℕ} {c : ℕ → 𝕜} (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1)
  (hmono : ∀ a b, a < b → b ≤ N → c a < c b) (hG : Generic (M * N) σ (cutDat M N c σ D))

include hN hc0 hcN hmono hG in
lemma isEv_evList {i : ℕ} (hi : i < M) : IsEv (hp D i) (hpN M σ D i) (evList M N c σ D i) :=
  ⟨evList_sorted hN hc0 hcN hmono hG hi, fun x =>
    (mem_evList hN hc0 hcN hmono hG hi x).trans (swaps_iff x)⟩

include hN hc0 hcN hmono hG in
/-- **The word of a cut braid is the word of the sorted swaps of its sectors.** -/
theorem word_sectors :
    word (M * N) σ (cutDat M N c σ D) = (List.range M).flatMap fun i =>
      (evList M N c σ D i).filterMap (ltr (hp D i) (hpN M σ D i)) := by
  unfold word
  rw [filterMap_range_mul]
  exact List.flatMap_congr fun i hi => sector_word_cut hN hc0 hcN hmono hG (List.mem_range.1 hi)

end cut

lemma flatMap_range_mid {α : Type*} (f : ℕ → List α) (j n : ℕ) :
    (List.range (j + 2 + n)).flatMap f = (List.range j).flatMap f ++ (f j ++ f (j + 1)) ++
      (List.range n).flatMap fun i => f (j + 2 + i) := by
  induction n with
  | zero =>
    simp only [Nat.add_zero, List.range_succ, List.flatMap_append, List.flatMap_cons,
      List.flatMap_nil, List.append_nil, List.range_zero, List.append_assoc]
  | succ n ih =>
    rw [show j + 2 + (n + 1) = (j + 2 + n) + 1 by omega, List.range_succ, List.flatMap_append, ih,
      List.range_succ, List.flatMap_append]
    simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc]

lemma flatMap_range_ends {α : Type*} (f : ℕ → List α) (n : ℕ) :
    (List.range (n + 2)).flatMap f =
      f 0 ++ ((List.range n).flatMap fun i => f (i + 1)) ++ f (n + 1) := by
  rw [List.range_succ, List.range_succ_eq_map, List.flatMap_append, List.flatMap_cons,
    List.flatMap_map]
  simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc]

section move

variable {D₀ D₁ : Fin (m + 1) → ℕ → 𝕜 × 𝕜}

/-- The data on the segment from `D₀` to `D₁`. -/
def Ds (D₀ D₁ : Fin (m + 1) → ℕ → 𝕜 × 𝕜) (s : 𝕜) : Fin (m + 1) → ℕ → 𝕜 × 𝕜 :=
  fun q j => (1 - s) • D₀ q j + s • D₁ q j

variable {p : Fin (m + 1)} {k : ℕ}

lemma Ds_unch (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j) (s : 𝕜) (q : Fin (m + 1)) (j : ℕ)
    (h : q ≠ p ∨ j ≠ k) : Ds D₀ D₁ s q j = D₀ q j := by
  simp only [Ds, hD q j h, ← add_smul, sub_add_cancel, one_smul]

lemma hp_unch (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j) {i : ℕ} (hi : i ≠ k) :
    hp D₁ i = hp D₀ i := funext fun q => hD q i (Or.inr hi)

lemma next_unch {D' : Fin (m + 1) → ℕ → 𝕜 × 𝕜}
    (hD' : ∀ q j, (q ≠ p ∨ j ≠ k) → D' q j = D₀ q j) {i : ℕ}
    (h1 : i + 1 < M → i + 1 ≠ k) (h2 : ¬ i + 1 < M → k ≠ 0) (q : Fin (m + 1)) :
    angDataNext M σ D' q i = angDataNext M σ D₀ q i := by
  unfold angDataNext
  split_ifs with h
  · exact hD' q (i + 1) (Or.inr (h1 h))
  · exact hD' (σ q) 0 (Or.inr (Ne.symm (h2 h)))

lemma hpN_unch (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j) {i : ℕ}
    (h1 : i + 1 < M → i + 1 ≠ k) (h2 : ¬ i + 1 < M → k ≠ 0) :
    hpN M σ D₁ i = hpN M σ D₀ i := funext fun q => next_unch hD h1 h2 q

variable {N N' : ℕ} {c c' : ℕ → 𝕜}

/-- **Moving one vertex**: the words read at the two ends of a move of one vertex are, after a
rotation, related by braid relations. -/
theorem move_vertex_rel (hM : 2 ≤ M) (hk : k < M)
    (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j)
    (hS : ∀ s ∈ Icc (0 : 𝕜) 1, SlabDistinct M σ (Ds D₀ D₁ s))
    (h₀ : InGeneral M σ D₀) (h₁ : InGeneral M σ D₁)
    (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : Generic (M * N) σ (cutDat M N c σ D₀))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : Generic (M * N') σ (cutDat M N' c' σ D₁)) :
    ∃ u v u' v' : List (Fin m × Bool), word (M * N) σ (cutDat M N c σ D₀) = u ++ v ∧
      word (M * N') σ (cutDat M N' c' σ D₁) = u' ++ v' ∧ WordRel (v ++ u) (v' ++ u') := by
  rw [word_sectors hN hc0 hcN hmono hG, word_sectors hN' hc0' hcN' hmono' hG']
  set l₀ := evList M N c σ D₀ with hl₀
  set l₁ := evList M N' c' σ D₁ with hl₁
  have E₀ : ∀ i, i < M → IsEv (hp D₀ i) (hpN M σ D₀ i) (l₀ i) := fun i hi =>
    isEv_evList hN hc0 hcN hmono hG hi
  have E₁ : ∀ i, i < M → IsEv (hp D₁ i) (hpN M σ D₁ i) (l₁ i) := fun i hi =>
    isEv_evList hN' hc0' hcN' hmono' hG' hi
  -- a sector away from the vertex reads the same
  have same : ∀ i, i < M → i ≠ k → (i + 1 < M → i + 1 ≠ k) → (¬ i + 1 < M → k ≠ 0) →
      (l₁ i).filterMap (ltr (hp D₁ i) (hpN M σ D₁ i)) =
        (l₀ i).filterMap (ltr (hp D₀ i) (hpN M σ D₀ i)) := by
    intro i hi h0 h1 h2
    have e := E₁ i hi
    rw [hp_unch hD h0, hpN_unch hD h1 h2] at e ⊢
    rw [e.eq (E₀ i hi)]
  rcases Nat.eq_zero_or_pos k with rfl | hk0
  · -- the vertex is on half-plane `0`: the last and the first sector
    obtain ⟨n, rfl⟩ : ∃ n, M = n + 2 := ⟨M - 2, by omega⟩
    rw [flatMap_range_ends, flatMap_range_ends]
    refine ⟨_, _, _, _, List.append_assoc _ _ _, List.append_assoc _ _ _, ?_⟩
    have hmid : ((List.range n).flatMap fun i =>
        (l₁ (i + 1)).filterMap (ltr (hp D₁ (i + 1)) (hpN (n + 2) σ D₁ (i + 1)))) =
        (List.range n).flatMap fun i =>
          (l₀ (i + 1)).filterMap (ltr (hp D₀ (i + 1)) (hpN (n + 2) σ D₀ (i + 1))) :=
      List.flatMap_congr fun i hi => by
        have := List.mem_range.1 hi
        exact same (i + 1) (by omega) (by omega) (fun _ => by omega) (fun h => by omega)
    rw [hmid, List.append_assoc, List.append_assoc]
    have hl : ¬ n + 1 + 1 < n + 2 := by omega
    have hC : hpN (n + 2) σ D₁ 0 = hpN (n + 2) σ D₀ 0 :=
      hpN_unch hD (fun _ => by omega) (fun h => by omega)
    have h1 : hp D₁ (n + 1) = hp D₀ (n + 1) := hp_unch hD (by omega)
    set A := rl σ.symm (hp D₀ (n + 1)) with hA
    have key : WordRel ((l₀ (n + 1)).filterMap (ltr (hp D₀ (n + 1)) (hpN (n + 2) σ D₀ (n + 1))) ++
        (l₀ 0).filterMap (ltr (hp D₀ 0) (hpN (n + 2) σ D₀ 0)))
        ((l₁ (n + 1)).filterMap (ltr (hp D₁ (n + 1)) (hpN (n + 2) σ D₁ (n + 1))) ++
        (l₁ 0).filterMap (ltr (hp D₁ 0) (hpN (n + 2) σ D₁ 0))) := by
      have wA0 : (l₀ (n + 1)).filterMap (ltr (hp D₀ (n + 1)) (hpN (n + 2) σ D₀ (n + 1))) =
          ((l₀ (n + 1)).map (rp σ.symm.symm)).filterMap (ltr A (hp D₀ 0)) := by
        rw [hpN_last (D := D₀) hl, hA]
        conv_rhs => rw [← rl_symm σ (hp D₀ 0)]
        exact (word_rl σ.symm _).symm
      have wA1 : (l₁ (n + 1)).filterMap (ltr (hp D₁ (n + 1)) (hpN (n + 2) σ D₁ (n + 1))) =
          ((l₁ (n + 1)).map (rp σ.symm.symm)).filterMap (ltr A (hp D₁ 0)) := by
        rw [hpN_last (D := D₁) hl, h1, hA]
        conv_rhs => rw [← rl_symm σ (hp D₁ 0)]
        exact (word_rl σ.symm _).symm
      rw [wA0, wA1, hC]
      have ia0 : IsEv A (hp D₀ 0) ((l₀ (n + 1)).map (rp σ.symm.symm)) := by
        have := (E₀ (n + 1) (by omega)).rl σ.symm
        rwa [hpN_last (D := D₀) hl, rl_symm] at this
      have ia1 : IsEv A (hp D₁ 0) ((l₁ (n + 1)).map (rp σ.symm.symm)) := by
        have := (E₁ (n + 1) (by omega)).rl σ.symm
        rwa [hpN_last (D := D₁) hl, rl_symm, h1] at this
      have ib1 := E₁ 0 (by omega)
      rw [hC] at ib1
      have ga0 : Gen A (hp D₀ 0) := by
        have := (gen_of h₀ (show n + 1 < n + 2 by omega)).rl σ.symm
        rwa [hpN_last (D := D₀) hl, rl_symm] at this
      have ga1 : Gen A (hp D₁ 0) := by
        have := (gen_of h₁ (show n + 1 < n + 2 by omega)).rl σ.symm
        rwa [hpN_last (D := D₁) hl, rl_symm, h1] at this
      have gb1 := gen_of h₁ (show 0 < n + 2 by omega)
      rw [hC] at gb1
      refine move_word (p := p)
        { fix := fun q hq => hD q 0 (Or.inl hq)
          ga0 := ga0
          gb0 := gen_of h₀ (by omega)
          ga1 := ga1
          gb1 := gb1
          cola := ?_
          colb := ?_ } ia0 (E₀ 0 (by omega)) ia1 ib1
      · intro s hs t ht q r e
        have e1 : ∀ q, (1 - t) • Ds D₀ D₁ s (σ.symm q) (n + 1) +
            t • angDataNext (n + 2) σ (Ds D₀ D₁ s) (σ.symm q) (n + 1) =
              Sec.pt A (Bs (hp D₀ 0) (hp D₁ 0) s) q t := by
          intro q
          simp only [angDataNext, if_neg hl, Equiv.apply_symm_apply]
          rw [Ds_unch hD s _ (n + 1) (Or.inr (by omega))]
          rfl
        exact σ.symm.injective (hS s hs (n + 1) (by omega) t ht _ _ (by rw [e1, e1]; exact e))
      · intro s hs t ht q r e
        have e1 : ∀ q, (1 - t) • Ds D₀ D₁ s q 0 + t • angDataNext (n + 2) σ (Ds D₀ D₁ s) q 0 =
            Sec.pt (Bs (hp D₀ 0) (hp D₁ 0) s) (hpN (n + 2) σ D₀ 0) q t := by
          intro q
          rw [next_unch (i := 0) (Ds_unch hD s) (fun _ => by omega) (fun h => by omega)]
          rfl
        exact hS s hs 0 (by omega) t ht _ _ (by rw [e1, e1]; exact e)
    simpa only [List.append_nil] using key.append ((List.range n).flatMap fun i =>
      (l₀ (i + 1)).filterMap (ltr (hp D₀ (i + 1)) (hpN (n + 2) σ D₀ (i + 1)))) []
  · -- the vertex is on half-plane `j + 1`: sectors `j` and `j + 1`
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ n, M = j + 2 + n := ⟨M - (j + 2), by omega⟩
    rw [flatMap_range_mid, flatMap_range_mid]
    refine ⟨[], _, [], _, (List.nil_append _).symm, (List.nil_append _).symm, ?_⟩
    simp only [List.append_nil]
    have hU : ((List.range j).flatMap fun i =>
        (l₁ i).filterMap (ltr (hp D₁ i) (hpN (j + 2 + n) σ D₁ i))) =
        (List.range j).flatMap fun i =>
          (l₀ i).filterMap (ltr (hp D₀ i) (hpN (j + 2 + n) σ D₀ i)) :=
      List.flatMap_congr fun i hi => by
        have := List.mem_range.1 hi
        exact same i (by omega) (by omega) (fun _ => by omega) (fun h => by omega)
    have hV : ((List.range n).flatMap fun i =>
        (l₁ (j + 2 + i)).filterMap (ltr (hp D₁ (j + 2 + i)) (hpN (j + 2 + n) σ D₁ (j + 2 + i)))) =
        (List.range n).flatMap fun i =>
          (l₀ (j + 2 + i)).filterMap
            (ltr (hp D₀ (j + 2 + i)) (hpN (j + 2 + n) σ D₀ (j + 2 + i))) :=
      List.flatMap_congr fun i hi => by
        have := List.mem_range.1 hi
        exact same (j + 2 + i) (by omega) (by omega) (fun _ => by omega) (fun _ => by omega)
    rw [hU, hV]
    refine WordRel.append ?_ _ _
    have hj : j + 1 < j + 2 + n := by omega
    have hC : hpN (j + 2 + n) σ D₁ (j + 1) = hpN (j + 2 + n) σ D₀ (j + 1) :=
      hpN_unch hD (fun _ => by omega) (fun _ => by omega)
    have h0 : hp D₁ j = hp D₀ j := hp_unch hD (by omega)
    rw [hpN_of_lt (D := D₀) hj, hpN_of_lt (D := D₁) hj, h0, hC]
    have ia0 := E₀ j (by omega)
    rw [hpN_of_lt (D := D₀) hj] at ia0
    have ia1 := E₁ j (by omega)
    rw [hpN_of_lt (D := D₁) hj, h0] at ia1
    have ib1 := E₁ (j + 1) hj
    rw [hC] at ib1
    have ga0 := gen_of h₀ (show j < j + 2 + n by omega)
    rw [hpN_of_lt (D := D₀) hj] at ga0
    have ga1 := gen_of h₁ (show j < j + 2 + n by omega)
    rw [hpN_of_lt (D := D₁) hj, h0] at ga1
    have gb1 := gen_of h₁ hj
    rw [hC] at gb1
    refine move_word (p := p)
      { fix := fun q hq => hD q (j + 1) (Or.inl hq)
        ga0 := ga0
        gb0 := gen_of h₀ hj
        ga1 := ga1
        gb1 := gb1
        cola := ?_
        colb := ?_ } ia0 (E₀ (j + 1) hj) ia1 ib1
    · intro s hs t ht q r e
      have e1 : ∀ q, (1 - t) • Ds D₀ D₁ s q j + t • angDataNext (j + 2 + n) σ (Ds D₀ D₁ s) q j =
          Sec.pt (hp D₀ j) (Bs (hp D₀ (j + 1)) (hp D₁ (j + 1)) s) q t := by
        intro q
        simp only [angDataNext, if_pos hj]
        rw [Ds_unch hD s q j (Or.inr (by omega))]
        rfl
      exact hS s hs j (by omega) t ht _ _ (by rw [e1, e1]; exact e)
    · intro s hs t ht q r e
      have e1 : ∀ q, (1 - t) • Ds D₀ D₁ s q (j + 1) +
          t • angDataNext (j + 2 + n) σ (Ds D₀ D₁ s) q (j + 1) =
            Sec.pt (Bs (hp D₀ (j + 1)) (hp D₁ (j + 1)) s) (hpN (j + 2 + n) σ D₀ (j + 1)) q t := by
        intro q
        rw [next_unch (i := j + 1) (Ds_unch hD s) (fun _ => by omega) (fun _ => by omega)]
        rfl
      exact hS s hs (j + 1) hj t ht _ _ (by rw [e1, e1]; exact e)

end move

end AngRead

end QOU.MathlibExt.PL
