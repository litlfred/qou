import Mathlib.Tactic
import QOU.BraidsAndKnots.CupNormalWordCount

/-! Glue: the transfer count `ext` is the number of actual words. -/

namespace QOU.BraidsAndKnots.CupNormalWordCount

open Finset

variable {n : ℕ} (a b : Fin n)

/-- Allowed step: no factor `a b`. -/
def ok (u v : Fin n) : Prop := ¬(u = a ∧ v = b)

instance : DecidableRel (ok a b) := fun u v => by unfold ok; infer_instance

/-- The normal words of length `k + 1` beginning with `x`, built letter by letter. -/
def words : ℕ → Fin n → Finset (List (Fin n))
  | 0, x => {[x]}
  | k + 1, x => (univ.filter (fun y => ok a b x y)).biUnion
      (fun y => (words k y).map ⟨List.cons x, List.cons_injective⟩)

theorem head_of_mem {k : ℕ} {x : Fin n} {w : List (Fin n)} (h : w ∈ words a b k x) :
    w.head? = some x := by
  cases k with
  | zero => simp [words] at h; simp [h]
  | succ k =>
    simp only [words, mem_biUnion, mem_map, Function.Embedding.coeFn_mk] at h
    obtain ⟨_, _, w', _, rfl⟩ := h; rfl

/-- **Membership**: exactly the lists of length `k + 1` that start with `x` and contain no `a b`. -/
theorem mem_words {k : ℕ} {x : Fin n} {w : List (Fin n)} :
    w ∈ words a b k x ↔ w.length = k + 1 ∧ w.head? = some x ∧ w.IsChain (ok a b) := by
  induction k generalizing x w with
  | zero =>
    simp only [words, mem_singleton]
    constructor
    · rintro rfl; exact ⟨rfl, rfl, List.IsChain.singleton _⟩
    · rintro ⟨hl, hh, -⟩
      match w, hl with
      | [u], _ => simp at hh; simp [hh]
  | succ k ih =>
    simp only [words, mem_biUnion, mem_filter, mem_univ, true_and, mem_map,
      Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨y, hy, w', hw', rfl⟩
      obtain ⟨hl, hh, hc⟩ := ih.mp hw'
      refine ⟨by simp [hl], rfl, ?_⟩
      match w', hh with
      | y' :: t, hh =>
        simp at hh; subst hh
        exact List.IsChain.cons_cons hy hc
    · rintro ⟨hl, hh, hc⟩
      match w, hl, hh, hc with
      | u :: y :: t, hl, hh, hc =>
        simp at hh; subst hh
        cases hc with
        | cons_cons h1 h2 => exact ⟨y, h1, y :: t, ih.mpr ⟨by simpa using hl, rfl, h2⟩, rfl⟩

/-- **Count**: `#words k x = ext k x`. -/
theorem card_words (k : ℕ) (x : Fin n) : ((words a b k x).card : ℤ) = ext a b k x := by
  induction k generalizing x with
  | zero => simp [words, ext]
  | succ k ih =>
    rw [words, card_biUnion]
    · simp only [card_map, Nat.cast_sum, ih, ext]
      rw [sum_filter]
      refine sum_congr rfl (fun y _ => ?_)
      unfold ok; split_ifs <;> simp_all
    · intro y _ y' _ hne
      rw [Function.onFun, disjoint_left]
      intro w h1 h2
      simp only [mem_map, Function.Embedding.coeFn_mk] at h1 h2
      obtain ⟨u, hu, rfl⟩ := h1
      obtain ⟨v, hv, hv'⟩ := h2
      have e := List.cons_injective hv'
      subst e
      exact hne (Option.some.inj ((head_of_mem a b hv).symm.trans (head_of_mem a b hu))).symm

/-- **All normal words**: the words of length `k + 1` with no factor `a b`. -/
def normalWords (k : ℕ) : Finset (List (Fin n)) := univ.biUnion (words a b k)

theorem mem_normalWords {k : ℕ} {w : List (Fin n)} :
    w ∈ normalWords a b k ↔ w.length = k + 1 ∧ w.IsChain (ok a b) := by
  simp only [normalWords, mem_biUnion, mem_univ, true_and, mem_words]
  constructor
  · rintro ⟨_, hl, _, hc⟩; exact ⟨hl, hc⟩
  · rintro ⟨hl, hc⟩
    match w, hl with
    | u :: _, hl => exact ⟨u, hl, rfl, hc⟩

/-- **Glue**: the number of normal words of length `k + 1` is `cnt (k + 1)`, so the
diamond-lemma basis of the one-relation algebra has Hilbert series `cnt`. -/
theorem card_normalWords (k : ℕ) : ((normalWords a b k).card : ℤ) = cnt a b (k + 1) := by
  rw [normalWords, card_biUnion]
  · simp only [Nat.cast_sum, card_words, cnt]
  · intro x _ y _ hne
    rw [Function.onFun, disjoint_left]
    intro w h1 h2
    exact hne (Option.some.inj ((head_of_mem a b h1).symm.trans (head_of_mem a b h2)))

end QOU.BraidsAndKnots.CupNormalWordCount
