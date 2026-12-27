/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Relation
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.SplitIfs

/-!
# Deleting strands from signed braid words

A word is a list of letters `(i, s)`: the strands at places `i` and `i + 1` cross, with sign `s`. `del k w` keeps the strands that
start at the places with `k = true`.

* `del_braidEq`: deletion respects equality of braids.
* `del_step`: a loop of two strands goes to a loop or to nothing, so a path of words goes to a path of words.
* `sum_del_le`: the crossings of disjoint groups of strands add up to at most the crossings of the whole word.
* `six_le_of_neutral`: a word on three strands with zero linking in pairs that is not trivial has at least six crossings.
* `nucleons_electron_cost`: `A` such groups and an electron have at least `6 A + 3` crossings together.
* `joint_path`: deleting the electron from a path of words gives a path that is nowhere higher and ends at least three lower.

Each nucleon is asked to be neutral and non-trivial by itself. Strands that regroup freely are not covered. No `sorry`, no axiom, no
empirical input.
-/

set_option autoImplicit false

namespace QOU.StrandDeletion

abbrev Word := List (ℕ × Bool)

/-- Exchange the entries at `i` and `i+1`. -/
def sw {α : Type*} (i : ℕ) (c : ℕ → α) : ℕ → α :=
  fun j => if j = i then c (i + 1) else if j = i + 1 then c i else c j

/-- What stands at each place after the word. -/
def after {α : Type*} (c : ℕ → α) : Word → ℕ → α
  | [] => c
  | x :: w => after (sw x.1 c) w

/-- How many kept strands stand before place `n`. -/
def rk (k : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | n + 1 => rk k n + (if k n then 1 else 0)

/-- The word left when only the strands with `k = true` are kept. -/
def del (k : ℕ → Bool) : Word → Word
  | [] => []
  | x :: w => (if k x.1 && k (x.1 + 1) then [(rk k x.1, x.2)] else []) ++ del (sw x.1 k) w

/-- The defining moves of the braid group. -/
inductive Rel : Word → Word → Prop
  | cancel (i s) : Rel [(i, s), (i, !s)] []
  | far (i j s t) (h : i + 2 ≤ j) : Rel [(i, s), (j, t)] [(j, t), (i, s)]
  | braid (i) : Rel [(i, true), (i + 1, true), (i, true)] [(i + 1, true), (i, true), (i + 1, true)]

/-- One move inside a word. -/
def Move (a b : Word) : Prop := ∃ u v x y, Rel x y ∧ a = u ++ x ++ v ∧ b = u ++ y ++ v

/-- Two words for the same braid. -/
def BraidEq : Word → Word → Prop := Relation.EqvGen Move

theorem BraidEq.context (u v : Word) {a b : Word} (h : BraidEq a b) : BraidEq (u ++ a ++ v) (u ++ b ++ v) := by
  induction h with
  | rel a b h =>
    obtain ⟨u', v', x, y, r, rfl, rfl⟩ := h
    exact .rel _ _ ⟨u ++ u', v' ++ v, x, y, r, by simp, by simp⟩
  | refl a => exact .refl _
  | symm a b _ ih => exact .symm _ _ ih
  | trans a b c _ _ ih₁ ih₂ => exact .trans _ _ _ ih₁ ih₂

theorem after_append {α : Type*} (c : ℕ → α) (u v : Word) : after c (u ++ v) = after (after c u) v := by
  induction u generalizing c with
  | nil => rfl
  | cons x u ih => exact ih _

theorem del_append (k : ℕ → Bool) (u v : Word) : del k (u ++ v) = del k u ++ del (after k u) v := by
  induction u generalizing k with
  | nil => rfl
  | cons x u ih => simp only [List.cons_append, del, after, ih, List.append_assoc]

theorem sw_sw {α : Type*} (i : ℕ) (c : ℕ → α) : sw i (sw i c) = c := by
  funext j; simp only [sw]; split_ifs <;> first | omega | simp_all

theorem sw_far {α : Type*} (i j : ℕ) (h : i + 2 ≤ j) (c : ℕ → α) : sw j (sw i c) = sw i (sw j c) := by
  funext m; simp only [sw]; split_ifs <;> first | omega | rfl

theorem sw_braid {α : Type*} (i : ℕ) (c : ℕ → α) :
    sw i (sw (i + 1) (sw i c)) = sw (i + 1) (sw i (sw (i + 1) c)) := by
  funext m; simp only [sw]; split_ifs <;> first | omega | rfl

theorem rk_congr {k k' : ℕ → Bool} {n : ℕ} (h : ∀ j < n, k j = k' j) : rk k n = rk k' n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [rk, ih fun j hj => h j (by omega), h n (by omega)]

theorem rk_mono (k : ℕ → Bool) {m n : ℕ} (h : m ≤ n) : rk k m ≤ rk k n := by
  induction n, h using Nat.le_induction with
  | base => rfl
  | succ n _ ih => exact ih.trans (Nat.le_add_right _ _)

theorem rk_sw_low (k : ℕ → Bool) {i n : ℕ} (h : n ≤ i) : rk (sw i k) n = rk k n :=
  rk_congr fun j hj => by simp only [sw]; split_ifs <;> first | omega | rfl

theorem rk_sw_high (k : ℕ → Bool) {i n : ℕ} (h : i + 2 ≤ n) : rk (sw i k) n = rk k n := by
  induction n, h using Nat.le_induction with
  | base =>
    have h1 : sw i k i = k (i + 1) := by simp [sw]
    have h2 : sw i k (i + 1) = k i := by simp [sw]
    simp only [rk, rk_sw_low k le_rfl, h1, h2]; omega
  | succ n hn ih =>
    have : sw i k n = k n := by simp only [sw]; split_ifs <;> first | omega | rfl
    simp only [rk, ih, this]

/-- Deletion turns each defining move into a defining move or into an equality. -/
theorem del_rel (k : ℕ → Bool) {x y : Word} (h : Rel x y) :
    after k x = after k y ∧ BraidEq (del k x) (del k y) := by
  have mv : ∀ {a b : Word}, Rel a b → BraidEq a b := fun {a b} r => .rel _ _ ⟨[], [], a, b, r, by simp, by simp⟩
  cases h with
  | cancel i s =>
    refine ⟨sw_sw i k, ?_⟩
    have h1 : sw i k i = k (i + 1) := by simp [sw]
    have h2 : sw i k (i + 1) = k i := by simp [sw]
    simp only [del, h1, h2, rk_sw_low k le_rfl, List.append_nil]
    cases k i <;> cases k (i + 1)
    · exact .refl _
    · exact .refl _
    · exact .refl _
    · exact mv (.cancel _ _)
  | far i j s t hij =>
    refine ⟨sw_far i j hij k, ?_⟩
    have h1 : sw i k j = k j := by simp only [sw]; split_ifs <;> first | omega | rfl
    have h2 : sw i k (j + 1) = k (j + 1) := by simp only [sw]; split_ifs <;> first | omega | rfl
    have h3 : sw j k i = k i := by simp only [sw]; split_ifs <;> first | omega | rfl
    have h4 : sw j k (i + 1) = k (i + 1) := by simp only [sw]; split_ifs <;> first | omega | rfl
    simp only [del, h1, h2, h3, h4, rk_sw_high k hij, rk_sw_low k (show i ≤ j by omega), List.append_nil]
    by_cases a : (k i && k (i + 1)) = true <;> by_cases b : (k j && k (j + 1)) = true
    · simp only [a, b, if_true]
      refine mv (.far _ _ _ _ ?_)
      have := rk_mono k hij
      simp only [Bool.and_eq_true] at a
      simp only [rk, a.1, a.2, if_true] at this
      omega
    all_goals simp only [a, b]; exact .refl _
  | braid i =>
    refine ⟨sw_braid i k, ?_⟩
    have e : i + 1 + 1 = i + 2 := rfl
    have r1 : ∀ k : ℕ → Bool, rk k (i + 1) = rk k i + (if k i then 1 else 0) := fun _ => rfl
    have r2 : rk (sw (i + 1) k) i = rk k i := rk_sw_low k (by omega)
    have r3 : rk (sw (i + 1) (sw i k)) i = rk k i := by rw [rk_sw_low _ (by omega), rk_sw_low _ le_rfl]
    have r4 : rk (sw i (sw (i + 1) k)) i = rk k i := by rw [rk_sw_low _ le_rfl, r2]
    simp only [del, r1, r2, r3, r4, rk_sw_low k le_rfl, List.append_nil]
    have q1 : i ≠ i + 1 := by omega
    have q2 : i ≠ i + 1 + 1 := by omega
    have q3 : i + 1 ≠ i + 1 + 1 := by omega
    simp only [sw, q1, q2, q3, q1.symm, q2.symm, q3.symm, if_true, if_false]
    cases k i <;> cases k (i + 1) <;> cases k (i + 1 + 1)
    all_goals first
      | exact .refl _
      | exact mv (.braid _)

/-- **Deleting strands is well defined on braids.** -/
theorem del_braidEq (k : ℕ → Bool) {a b : Word} (h : BraidEq a b) :
    after k a = after k b ∧ BraidEq (del k a) (del k b) := by
  induction h with
  | rel a b h =>
    obtain ⟨u, v, x, y, r, rfl, rfl⟩ := h
    obtain ⟨h1, h2⟩ := del_rel (after k u) r
    refine ⟨by simp only [after_append, h1], ?_⟩
    simp only [del_append, after_append, h1]
    exact h2.context _ _
  | refl a => exact ⟨rfl, .refl _⟩
  | symm a b _ ih => exact ⟨ih.1.symm, .symm _ _ ih.2⟩
  | trans a b c _ _ ih₁ ih₂ => exact ⟨ih₁.1.trans ih₂.1, .trans _ _ _ ih₁.2 ih₂.2⟩

/-- A step of a path: another word for the same braid, or a loop of two strands put in or taken out. -/
inductive Step : Word → Word → Prop
  | same {a b} (h : BraidEq a b) : Step a b
  | loop (u v i s) : Step (u ++ v) (u ++ [(i, s), (i, s)] ++ v)
  | unloop (u v i s) : Step (u ++ [(i, s), (i, s)] ++ v) (u ++ v)

theorem del_loop (k : ℕ → Bool) (u v : Word) (i : ℕ) (s : Bool) :
    del k (u ++ [(i, s), (i, s)] ++ v) = del k (u ++ v) ∨
      ∃ j, del k (u ++ [(i, s), (i, s)] ++ v) = del k u ++ [(j, s), (j, s)] ++ del (after k u) v := by
  have h1 : ∀ k : ℕ → Bool, sw i k i = k (i + 1) := by simp [sw]
  have h2 : ∀ k : ℕ → Bool, sw i k (i + 1) = k i := by simp [sw]
  simp only [del_append, after_append, after, del, sw_sw, h1, h2, rk_sw_low _ le_rfl, List.append_nil]
  cases after k u i <;> cases after k u (i + 1)
  · left; simp
  · left; simp
  · left; simp
  · right; exact ⟨_, rfl⟩

/-- **A path of words goes to a path of words when strands are deleted.** -/
theorem del_step (k : ℕ → Bool) {a b : Word} (h : Step a b) : Step (del k a) (del k b) := by
  cases h with
  | same h => exact .same (del_braidEq k h).2
  | loop u v i s =>
    rcases del_loop k u v i s with h | ⟨j, h⟩
    · rw [h]; exact .same (.refl _)
    · rw [h, del_append]; exact .loop _ _ _ _
  | unloop u v i s =>
    rcases del_loop k u v i s with h | ⟨j, h⟩
    · rw [h]; exact .same (.refl _)
    · rw [h, del_append]; exact .unloop _ _ _ _

/-- **Disjoint groups of strands**, given by a colour `c` of the starting places, have together at most
the crossings of the whole word. -/
theorem sum_del_le {ι : Type*} [DecidableEq ι] (S : Finset ι) (c : ℕ → ι) (w : Word) :
    ∑ a ∈ S, (del (fun j => decide (c j = a)) w).length ≤ w.length := by
  induction w generalizing c with
  | nil => simp [del]
  | cons x w ih =>
    have hs : ∀ a, sw x.1 (fun j => decide (c j = a)) = fun j => decide (sw x.1 c j = a) := by
      intro a; funext j; simp only [sw]; split_ifs <;> rfl
    simp only [del, List.length_append, Finset.sum_add_distrib, hs, List.length_cons]
    have h1 : ∑ a ∈ S, (if (decide (c x.1 = a) && decide (c (x.1 + 1) = a)) = true
        then [(rk (fun j => decide (c j = a)) x.1, x.2)] else []).length ≤ 1 := by
      calc _ ≤ ∑ a ∈ S, (if c x.1 = a then 1 else 0) := by
            refine Finset.sum_le_sum fun a _ => ?_
            by_cases h : c x.1 = a <;> by_cases h' : c (x.1 + 1) = a <;> simp [h, h']
        _ ≤ 1 := by rw [Finset.sum_ite_eq]; split_ifs <;> simp
    have := ih (sw x.1 c)
    omega

theorem del_length_le (k : ℕ → Bool) (w : Word) : (del k w).length ≤ w.length := by
  have := sum_del_le {true} k w
  simpa using this

/-! ## Three strands -/

/-- Signed crossings of the strands that start at `a` and `b`; twice the linking number for a pure word. -/
def lk (a b : ℕ) (p : ℕ → ℕ) : Word → ℤ
  | [] => 0
  | x :: w => (if (p x.1 = a ∧ p (x.1 + 1) = b) ∨ (p x.1 = b ∧ p (x.1 + 1) = a) then (if x.2 then 1 else -1) else 0)
      + lk a b (sw x.1 p) w

/-- The matrix of a word on three strands: the crossings go to the two shears of `SL(2, ℤ)`. -/
def mat : Word → ℤ × ℤ × ℤ × ℤ
  | [] => (1, 0, 0, 1)
  | x :: w =>
    let m := mat w
    let e : ℤ := if x.2 then 1 else -1
    if x.1 = 0 then (m.1 + e * m.2.2.1, m.2.1 + e * m.2.2.2, m.2.2.1, m.2.2.2)
    else (m.1, m.2.1, m.2.2.1 - e * m.1, m.2.2.2 - e * m.2.1)

/-- Three strands return home with zero linking in pairs, and the braid is not trivial. -/
def Neutral (w : Word) : Prop :=
  (∀ x ∈ w, x.1 < 2) ∧ (∀ j < 3, after id w j = j) ∧ lk 0 1 id w = 0 ∧ lk 0 2 id w = 0 ∧ lk 1 2 id w = 0 ∧
    mat w ≠ (1, 0, 0, 1)

/-- The outer strands change sides, as in the electron word. -/
def Turned (w : Word) : Prop := (∀ x ∈ w, x.1 < 2) ∧ after id w 0 = 2 ∧ after id w 2 = 0

def letters : List (ℕ × Bool) := [(0, true), (0, false), (1, true), (1, false)]
def words : ℕ → List Word
  | 0 => [[]]
  | n + 1 => (words n).flatMap fun w => letters.map (· :: w)

theorem mem_words (w : Word) (h : ∀ x ∈ w, x.1 < 2) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons x w ih =>
    simp only [List.length_cons, words, List.mem_flatMap, List.mem_map]
    refine ⟨w, ih fun y hy => h y (by simp [hy]), x, ?_, rfl⟩
    obtain ⟨i, s⟩ := x
    have : i < 2 := h (i, s) (by simp)
    interval_cases i <;> cases s <;> simp [letters]

/-- **A neutral nontrivial word on three strands has at least six crossings** (all shorter words are checked). -/
theorem six_le_of_neutral {w : Word} (h : Neutral w) : 6 ≤ w.length := by
  by_contra hl
  have key : ∀ n < 6, ∀ w ∈ words n, (decide (after id w 0 = 0) && decide (after id w 1 = 1) &&
      decide (after id w 2 = 2) && decide (lk 0 1 id w = 0) && decide (lk 0 2 id w = 0) &&
      decide (lk 1 2 id w = 0) && decide (mat w ≠ (1, 0, 0, 1))) = false := by decide +kernel
  have := key _ (by omega) w (mem_words w h.1)
  obtain ⟨-, hp, h1, h2, h3, h4⟩ := h
  simp [hp 0 (by omega), hp 1 (by omega), hp 2 (by omega), h1, h2, h3, h4] at this

theorem three_le_of_turned {w : Word} (h : Turned w) : 3 ≤ w.length := by
  by_contra hl
  have key : ∀ n < 3, ∀ w ∈ words n, after id w 0 = 2 → after id w 2 = 0 → False := by decide +kernel
  exact key _ (by omega) w (mem_words w h.1) h.2.1 h.2.2

def nucleon : Word := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]
def electron : Word := [(0, true), (1, true), (0, true)]
theorem nucleon_neutral : Neutral nucleon := by unfold Neutral; decide +kernel
theorem electron_turned : Turned electron := by unfold Turned; decide +kernel

/-- **`A` nucleons and an electron cost at least `6 A + 3`**, however their strands are entangled with each other
and with further strands. Colours `0 … A-1` are the nucleons, `A` is the electron, the rest is free. -/
theorem nucleons_electron_cost {A : ℕ} (c : ℕ → ℕ) (w : Word)
    (hn : ∀ a < A, Neutral (del (fun j => decide (c j = a)) w))
    (he : Turned (del (fun j => decide (c j = A)) w)) : 6 * A + 3 ≤ w.length := by
  have h := sum_del_le (Finset.range (A + 1)) c w
  rw [Finset.sum_range_succ] at h
  have h1 : 6 * A ≤ ∑ a ∈ Finset.range A, (del (fun j => decide (c j = a)) w).length := by
    calc 6 * A = ∑ _a ∈ Finset.range A, 6 := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum fun a ha => six_le_of_neutral (hn a (Finset.mem_range.mp ha))
  have := three_le_of_turned he
  omega

theorem nucleons_cost {A : ℕ} (c : ℕ → ℕ) (w : Word)
    (hn : ∀ a < A, Neutral (del (fun j => decide (c j = a)) w)) : 6 * A ≤ w.length := by
  calc 6 * A = ∑ _a ∈ Finset.range A, 6 := by simp [mul_comm]
    _ ≤ _ := Finset.sum_le_sum fun a ha => six_le_of_neutral (hn a (Finset.mem_range.mp ha))
    _ ≤ _ := sum_del_le _ c w

/-- **Beta decay does not help.** A joint path that stays at or below `H` crossings and ends with an electron on
strands outside `k` gives a path of the kept strands at or below `H`, and its end is at least three lower. -/
theorem joint_path (k ke : ℕ → Bool) (hk : ∀ j, ¬(k j = true ∧ ke j = true)) {H : ℕ} {a b : Word}
    (hp : Relation.ReflTransGen (fun x y => Step x y ∧ y.length ≤ H) a b) (he : Turned (del ke b)) :
    Relation.ReflTransGen (fun x y => Step x y ∧ y.length ≤ H) (del k a) (del k b) ∧
      (del k b).length + 3 ≤ b.length := by
  refine ⟨hp.lift (del k) fun x y h => ⟨del_step k h.1, (del_length_le k y).trans h.2⟩, ?_⟩
  have h := sum_del_le {0, 1} (fun j => if k j then 0 else if ke j then 1 else 2) b
  rw [Finset.sum_pair (by decide)] at h
  have e0 : (fun j => decide ((if k j then 0 else if ke j then 1 else 2) = 0)) = k := by
    funext j; cases k j <;> cases ke j <;> rfl
  have e1 : (fun j => decide ((if k j then 0 else if ke j then 1 else 2) = 1)) = ke := by
    funext j; have := hk j; revert this; cases k j <;> cases ke j <;> simp
  rw [e0, e1] at h
  have := three_le_of_turned he
  omega

end QOU.StrandDeletion
