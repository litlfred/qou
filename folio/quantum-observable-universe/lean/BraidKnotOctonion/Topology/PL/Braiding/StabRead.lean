-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead

set_option autoImplicit false

/-!
# The word of a closed braid with a new innermost strand

Let `D` be the data of a closed braid on `m + 1` strands, and `D'` the data of one on `m + 2`
strands. The strand `r` of the first is the strand `r + 1` of the second, and the strand `0` of the
second is new. The new strand is the innermost one, and near the end it changes places with one other
strand `s`, which is then the innermost strand of the first closed braid.

Then the word of `D'` is the word of `D` with every letter moved up by one, and with one more letter
`σ_0^{±1}`, for the change of places.

There are three kinds of sectors:

* `Quiet`: all strands of `D` have the same data in `D'`, and the new strand is inside them;
* `Pair`: all strands except `s` have the same data in `D'`. Both `s` and the new strand are inside
  them, and these two do not change places;
* one sector in which `s` and the new strand change places, and all other strands are as in `Pair`.

## What is a DEFINITION here

* `up` — a letter moved up by one.
* `AngRead.Follows` — the relation between `D` and `D'` in the sectors other than the special one.

## What is a THEOREM here

* `AngRead.word_stab` — **the word of `D'`**.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- The letter with all strands moved up by one. -/
def up {m : ℕ} (x : Fin m × Bool) : Fin (m + 1) × Bool := (x.1.succ, x.2)

namespace AngRead

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {σ' : Equiv.Perm (Fin (m + 2))}
  {D : Fin (m + 1) → ℕ → ℝ × ℝ} {D' : Fin (m + 2) → ℕ → ℝ × ℝ} {s : Fin (m + 1)} {k : ℕ}

variable (M σ σ' D D' s k) in
/-- **All strands but `s` have the same data**, and lie outside of `s` and of the new strand. -/
structure Outer : Prop where
  st : ∀ r, r ≠ s → D' r.succ k = D r k
  nx : ∀ r, r ≠ s → angDataNext M σ' D' r.succ k = angDataNext M σ D r k
  st0 : ∀ r, r ≠ s → (D r k).1 < (D' 0 k).1
  nx0 : ∀ r, r ≠ s → (angDataNext M σ D r k).1 < (angDataNext M σ' D' 0 k).1
  st1 : ∀ r, r ≠ s → (D r k).1 < (D' s.succ k).1
  nx1 : ∀ r, r ≠ s → (angDataNext M σ D r k).1 < (angDataNext M σ' D' s.succ k).1
  st2 : ∀ r, r ≠ s → (D r k).1 < (D s k).1
  nx2 : ∀ r, r ≠ s → (angDataNext M σ D r k).1 < (angDataNext M σ D s k).1

variable (M σ σ' D D' k) in
/-- **All strands have the same data**, and lie outside of the new strand. -/
structure Quiet : Prop where
  st : ∀ r, D' r.succ k = D r k
  nx : ∀ r, angDataNext M σ' D' r.succ k = angDataNext M σ D r k
  st0 : ∀ r, (D r k).1 < (D' 0 k).1
  nx0 : ∀ r, (angDataNext M σ D r k).1 < (angDataNext M σ' D' 0 k).1

variable (M σ σ' D D' s k) in
/-- The two closed braids agree in sector `k`, up to the new strand. -/
def Follows : Prop :=
  Quiet M σ σ' D D' k ∨ (Outer M σ σ' D D' s k ∧ ¬ Swaps M σ' D' k 0 s.succ ∧
    ¬ Swaps M σ' D' k s.succ 0)

lemma Outer.swaps_iff (h : Outer M σ σ' D D' s k) {p q : Fin (m + 1)} (hp : p ≠ s) (hq : q ≠ s) :
    Swaps M σ' D' k p.succ q.succ ↔ Swaps M σ D k p q := by
  unfold Swaps; rw [h.st p hp, h.st q hq, h.nx p hp, h.nx q hq]

lemma Outer.ne (h : Outer M σ σ' D D' s k) {p q : Fin (m + 1)} (hs : Swaps M σ D k p q) :
    p ≠ s ∧ q ≠ s := by
  constructor
  · rintro rfl
    exact lt_asymm hs.2 (h.nx2 q hs.ne.symm)
  · rintro rfl
    exact lt_asymm hs.1 (h.st2 p hs.ne)

/-- The number of strands inside, with the new strand counted. -/
lemma rank_succ {p : Fin (m + 1)} (h0 : (D' p.succ k).1 < (D' 0 k).1)
    (h : ∀ q, (D' p.succ k).1 < (D' q.succ k).1 ↔ (D p k).1 < (D q k).1) :
    rank D' k p.succ = rank D k p + 1 := by
  unfold rank
  have e : (Finset.univ.filter fun q => (D' p.succ k).1 < (D' q k).1) =
      insert 0 ((Finset.univ.filter fun q => (D p k).1 < (D q k).1).map (Fin.succEmb _)) := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_map,
      Fin.coe_succEmb]
    refine Fin.cases ?_ (fun q => ?_) q
    · simp [h0]
    · simp only [h q, Fin.succ_ne_zero, false_or, Fin.succ_inj, exists_eq_right]
  rw [e, Finset.card_insert_of_notMem (by simp [Fin.succ_ne_zero]), Finset.card_map]

/-- What a swap of the first closed braid gives in the second one. -/
lemma Follows.of_swaps (h : Follows M σ σ' D D' s k) {p q : Fin (m + 1)} (hs : Swaps M σ D k p q) :
    Swaps M σ' D' k p.succ q.succ ∧ rank D' k p.succ = rank D k p + 1 ∧
      innerOver M σ' D' k p.succ q.succ = innerOver M σ D k p q := by
  rcases h with h | ⟨h, -, -⟩
  · refine ⟨by unfold Swaps; rw [h.st, h.st, h.nx, h.nx]; exact hs,
      rank_succ (by rw [h.st]; exact h.st0 p) (fun r => by rw [h.st, h.st]), ?_⟩
    unfold innerOver; rw [h.st, h.st, h.nx, h.nx]
  · obtain ⟨hp, hq⟩ := h.ne hs
    refine ⟨(h.swaps_iff hp hq).2 hs, rank_succ (by rw [h.st p hp]; exact h.st0 p hp) (fun r => ?_), ?_⟩
    · by_cases hr : r = s
      · subst hr
        rw [h.st p hp]
        exact iff_of_true (h.st1 p hp) (h.st2 p hp)
      · rw [h.st p hp, h.st r hr]
    · unfold innerOver; rw [h.st p hp, h.st q hq, h.nx p hp, h.nx q hq]

/-- Every swap of the second closed braid comes from one of the first. -/
lemma Follows.swaps_of (h : Follows M σ σ' D D' s k) {p q : Fin (m + 2)}
    (hs : Swaps M σ' D' k p q) : ∃ p' q', p = p'.succ ∧ q = q'.succ ∧ Swaps M σ D k p' q' := by
  rcases h with h | ⟨h, h1, h2⟩
  · induction p using Fin.cases with
    | zero =>
      induction q using Fin.cases with
      | zero => exact absurd rfl hs.ne
      | succ q => exact absurd hs.2 (by rw [h.nx]; exact (h.nx0 q).not_gt)
    | succ p =>
      induction q using Fin.cases with
      | zero => exact absurd hs.1 (by rw [h.st]; exact (h.st0 p).not_gt)
      | succ q =>
        refine ⟨p, q, rfl, rfl, ?_⟩
        unfold Swaps at hs; rw [h.st, h.st, h.nx, h.nx] at hs; exact hs
  · induction p using Fin.cases with
    | zero =>
      induction q using Fin.cases with
      | zero => exact absurd rfl hs.ne
      | succ q =>
        by_cases hq : q = s
        · subst hq; exact absurd hs h1
        · exact absurd hs.2 (by rw [h.nx q hq]; exact (h.nx0 q hq).not_gt)
    | succ p =>
      induction q using Fin.cases with
      | zero =>
        by_cases hp : p = s
        · subst hp; exact absurd hs h2
        · exact absurd hs.1 (by rw [h.st p hp]; exact (h.st0 p hp).not_gt)
      | succ q =>
        by_cases hp : p = s
        · subst hp
          have hq : q ≠ p := fun e => hs.ne (by rw [e])
          exact absurd hs.2 (by rw [h.nx q hq]; exact (h.nx1 q hq).not_gt)
        · by_cases hq : q = s
          · subst hq
            exact absurd hs.1 (by rw [h.st p hp]; exact (h.st1 p hp).not_gt)
          · exact ⟨p, q, rfl, rfl, (h.swaps_iff hp hq).1 hs⟩

/-- **The letter of a sector** is moved up by one. -/
lemma Follows.letter (h : Follows M σ σ' D D' s k) (hG : Generic M σ D) (hG' : Generic M σ' D')
    (hk : k < M) : letter (M := M) (σ := σ') (D := D') k =
      (letter (M := M) (σ := σ) (D := D) k).map up := by
  by_cases hs : ∃ p q, Swaps M σ D k p q
  · obtain ⟨p, q, hs⟩ := hs
    obtain ⟨h1, h2, h3⟩ := h.of_swaps hs
    rw [letter_of_swaps hG hk hs, letter_of_swaps hG' hk h1, h3]
    exact congrArg some (Prod.ext (Fin.ext h2) rfl)
  · rw [letter_of_not (σ := σ) k (by push_neg at hs; exact hs), letter_of_not (σ := σ') k fun p q hs' => ?_]
    · rfl
    · obtain ⟨p', q', -, -, h1⟩ := h.swaps_of hs'
      exact hs ⟨p', q', h1⟩

/-- **The word of a closed braid with a new innermost strand.** -/
theorem word_stab (hG' : Generic M σ' D') {k₁ : ℕ} (hk₁ : k₁ < M)
    (h : ∀ k, k < M → k ≠ k₁ → Follows M σ σ' D D' s k) (h₁ : Outer M σ σ' D D' s k₁)
    (hs : Swaps M σ' D' k₁ 0 s.succ) (hinj : ∀ k, k < M → ∀ p q, (D p k).1 = (D q k).1 → p = q) :
    Generic M σ D ∧ ∃ (u v : List (Fin m × Bool)) (e : Bool), word M σ D = u ++ v ∧
      word M σ' D' = u.map up ++ (0, e) :: v.map up := by
  have hn : ∀ p q, ¬ Swaps M σ D k₁ p q := fun p q h2 => by
    obtain ⟨hp, hq⟩ := h₁.ne h2
    have := (hG'.one k₁ hk₁ _ _ _ _ ((h₁.swaps_iff hp hq).2 h2) hs).1
    exact Fin.succ_ne_zero _ this
  have hG : Generic M σ D := by
    refine ⟨hinj, fun k hk p q p' q' h2 h3 => ?_⟩
    by_cases hk' : k = k₁
    · subst hk'; exact absurd h2 (hn p q)
    · have := hG'.one k hk _ _ _ _ ((h k hk hk').of_swaps h2).1 ((h k hk hk').of_swaps h3).1
      exact ⟨Fin.succ_injective _ this.1, Fin.succ_injective _ this.2⟩
  refine ⟨hG, ((List.range k₁).filterMap (AngRead.letter (M := M) (σ := σ) (D := D))),
    (((List.range (M - k₁ - 1)).map (k₁ + 1 + ·)).filterMap
      (AngRead.letter (M := M) (σ := σ) (D := D))), innerOver M σ' D' k₁ 0 s.succ, ?_, ?_⟩
  all_goals
    have hr : List.range M = List.range k₁ ++ k₁ :: (List.range (M - k₁ - 1)).map (k₁ + 1 + ·) := by
      conv_lhs => rw [show M = k₁ + 1 + (M - k₁ - 1) by omega, List.range_add, List.range_succ]
      simp
  · rw [word, hr, List.filterMap_append, List.filterMap_cons, letter_of_not k₁ hn]
  · rw [word, hr, List.filterMap_append, List.filterMap_cons, letter_of_swaps hG' hk₁ hs,
      List.map_filterMap, List.map_filterMap]
    have h0 : rank D' k₁ 0 = 0 := by
      unfold rank
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro q _
      induction q using Fin.cases with
      | zero => exact lt_irrefl _
      | succ q =>
        by_cases hq : q = s
        · subst hq; exact hs.1.not_gt
        · rw [h₁.st q hq]; exact (h₁.st0 q hq).not_gt
    refine congrArg₂ (· ++ ·) (List.filterMap_congr fun k hk => ?_)
      (congrArg₂ List.cons (Prod.ext (Fin.ext h0) rfl) (List.filterMap_congr fun k hk => ?_))
    · have := List.mem_range.1 hk
      exact (h k (by omega) (by omega)).letter hG hG' (by omega)
    · obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hk
      have := List.mem_range.1 hj
      exact (h _ (by omega) (by omega)).letter hG hG' (by omega)

end AngRead

end QOU.MathlibExt.PL
