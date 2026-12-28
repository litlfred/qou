import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.LinearCombination
import QOU.StandardModel.ThreeStrandPureBraidMilnor

/-!
# Cut crossings, connected parts, and the three-strand entanglement of the Borromean word

A braid word is a list of letters `(i, s)`: the crossing of the positions `i` and `i + 1` with sign `s`. `cut` counts the signed
crossings between a set `A` of strands and the other strands, and `self` the other crossings.
-/

namespace QOU.BraidKnot.VirtualSubwords

open Finset Equiv

/-- A braid letter on `n + 1` strands: the position of the crossing and its sign (`true` is positive). -/
abbrev Letter (n : ℕ) := Fin n × Bool

/-- The sign of a crossing. -/
def sign {n : ℕ} (l : Letter n) : ℤ := if l.2 then 1 else -1

/-- The permutation of the positions of one crossing. -/
def tau {n : ℕ} (l : Letter n) : Perm (Fin (n + 1)) := swap l.1.castSucc l.1.succ

/-- The strand at each position after a word, for the strand assignment `p` before it. -/
def after {n : ℕ} (p : Perm (Fin (n + 1))) : List (Letter n) → Perm (Fin (n + 1))
  | [] => p
  | l :: w => after (p * tau l) w

/-- Whether the crossing `l` is between a strand in `A` and a strand outside `A`. -/
def crosses {n : ℕ} (A : Finset (Fin (n + 1))) (p : Perm (Fin (n + 1))) (l : Letter n) : Bool :=
  decide (p l.1.castSucc ∈ A) != decide (p l.1.succ ∈ A)

/-- The signed number of crossings between `A` and its complement. -/
def cut {n : ℕ} (A : Finset (Fin (n + 1))) (p : Perm (Fin (n + 1))) : List (Letter n) → ℤ
  | [] => 0
  | l :: w => (if crosses A p l then sign l else 0) + cut A (p * tau l) w

/-- The signed number of the other crossings. -/
def self {n : ℕ} (A : Finset (Fin (n + 1))) (p : Perm (Fin (n + 1))) : List (Letter n) → ℤ
  | [] => 0
  | l :: w => (if crosses A p l then 0 else sign l) + self A (p * tau l) w

/-- The writhe. -/
def writhe {n : ℕ} (w : List (Letter n)) : ℤ := (w.map sign).sum

theorem writhe_split {n : ℕ} (A : Finset (Fin (n + 1))) (w : List (Letter n)) :
    ∀ p, writhe w = cut A p w + self A p w := by
  induction w with
  | nil => intro p; simp [writhe, cut, self]
  | cons l w ih =>
    intro p
    have := ih (p * tau l)
    simp only [writhe, List.map_cons, List.sum_cons, cut, self] at this ⊢
    split_ifs <;> omega

/-- The sum of the positions of the strands in `A`. -/
def place {n : ℕ} (A : Finset (Fin (n + 1))) (p : Perm (Fin (n + 1))) : ℤ := ∑ i, if p i ∈ A then (i : ℤ) else 0

theorem place_step {n : ℕ} (A : Finset (Fin (n + 1))) (p : Perm (Fin (n + 1))) (l : Letter n) :
    (2 : ℤ) ∣ place A (p * tau l) - place A p - (if crosses A p l then sign l else 0) := by
  have hne : l.1.castSucc ≠ l.1.succ := (Fin.castSucc_lt_succ _).ne
  have e : place A (p * tau l) - place A p =
      ((if p l.1.succ ∈ A then (l.1.castSucc : ℤ) else 0) - if p l.1.castSucc ∈ A then (l.1.castSucc : ℤ) else 0) +
      ((if p l.1.castSucc ∈ A then (l.1.succ : ℤ) else 0) - if p l.1.succ ∈ A then (l.1.succ : ℤ) else 0) := by
    rw [place, place, ← sum_sub_distrib, ← sum_subset (subset_univ {l.1.castSucc, l.1.succ}), sum_pair hne]
    · simp [tau]
    · intro i _ hi
      rw [mem_insert, mem_singleton, not_or] at hi
      simp [tau, swap_apply_of_ne_of_ne hi.1 hi.2]
  rw [e]
  have v : ((l.1.succ : Fin (n + 1)) : ℤ) = (l.1.castSucc : Fin (n + 1)) + 1 := by simp
  rw [v]
  by_cases h1 : p l.1.castSucc ∈ A <;> by_cases h2 : p l.1.succ ∈ A <;> cases hs : l.2 <;> simp [crosses, sign, h1, h2, hs]

/-- A pure word crosses every cut an even number of times, counted with sign. -/
theorem cut_even {n : ℕ} (A : Finset (Fin (n + 1))) (w : List (Letter n)) :
    ∀ p, (2 : ℤ) ∣ place A (after p w) - place A p - cut A p w := by
  induction w with
  | nil => intro p; simp [after, cut]
  | cons l w ih =>
    intro p
    have h1 := ih (p * tau l)
    have h2 := place_step A p l
    simp only [after, cut]
    omega

/-- The connected part of `F` on `T`. -/
def connected {ι R : Type*} [CommRing R] (F : Finset ι → R) (T : Finset ι) : R :=
  (-1) ^ T.card * ∑ U ∈ T.powerset, (-1) ^ U.card * F U

theorem connected_pair {ι R : Type*} [DecidableEq ι] [CommRing R] (F : Finset ι → R) {a b : ι} (h : a ≠ b) :
    connected F {a, b} = F {a, b} - F {a} - F {b} + F ∅ := by
  have hb : a ∉ insert b (∅ : Finset ι) := by simpa using h
  rw [connected, card_pair h, ← insert_empty_eq b, sum_powerset_insert hb]
  simp only [sum_powerset_insert (notMem_empty b), powerset_empty, sum_singleton]
  simp [card_pair h]
  ring

/-- A sum that does not see one element of `T` cancels in pairs. -/
theorem cancel {ι R : Type*} [DecidableEq ι] [CommRing R] (F : Finset ι → R) {T : Finset ι} {e : ι} (he : e ∈ T)
    (h : ∀ U ⊆ T.erase e, F (insert e U) = F U) : ∑ U ∈ T.powerset, (-1) ^ U.card * F U = 0 := by
  rw [← insert_erase he, sum_powerset_insert (notMem_erase e T), ← sum_add_distrib]
  refine sum_eq_zero fun U hU => ?_
  have hU := mem_powerset.1 hU
  rw [card_insert_of_notMem fun k => notMem_erase e T (hU k), h U hU]
  ring

/-- The connected part vanishes when `T` splits. -/
theorem connected_split {ι R : Type*} [DecidableEq ι] [CommRing R] (F : Finset ι → R) {T₁ T₂ : Finset ι} (d : Disjoint T₁ T₂)
    (h1 : T₁.Nonempty) (h2 : T₂.Nonempty) (h : ∀ U ⊆ T₁ ∪ T₂, F U = F (U ∩ T₁) + F (U ∩ T₂)) : connected F (T₁ ∪ T₂) = 0 := by
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  rw [connected, sum_congr rfl fun U hU => by rw [h U (mem_powerset.1 hU), mul_add], sum_add_distrib,
    cancel (fun U => F (U ∩ T₁)) (mem_union_right _ hb) fun U _ => by simp only [insert_inter_of_notMem (disjoint_right.1 d hb)],
    cancel (fun U => F (U ∩ T₂)) (mem_union_left _ ha) fun U _ => by simp only [insert_inter_of_notMem (disjoint_left.1 d ha)]]
  ring

/-- The connected part of a function that vanishes on every proper subset of three strands is its value on all three. -/
theorem connected_three {R : Type*} [CommRing R] (F : Finset (Fin 3) → R) (h : ∀ U, U ≠ univ → F U = 0) :
    connected F univ = F univ := by
  rw [connected, sum_eq_single_of_mem univ (mem_powerset.2 (subset_univ _)) fun U _ hU => by rw [h U hU, mul_zero]]
  rw [← mul_assoc, ← mul_pow]
  simp

/-- The reduced Burau action of `σ₀` on pairs, for a unit `t`. -/
def burau0 {R : Type*} [CommRing R] (t : Rˣ) : Perm (R × R) where
  toFun v := (-t * v.1 + v.2, v.2)
  invFun v := (-↑t⁻¹ * (v.1 - v.2), v.2)
  left_inv v := by ext <;> simp
  right_inv v := by ext <;> simp

/-- The reduced Burau action of `σ₁` on pairs. -/
def burau1 {R : Type*} [CommRing R] (t : Rˣ) : Perm (R × R) where
  toFun v := (v.1, t * v.1 - t * v.2)
  invFun v := (v.1, v.1 - ↑t⁻¹ * v.2)
  left_inv v := by ext <;> simp [mul_sub]
  right_inv v := by ext <;> simp [mul_sub]

/-- The trace of a map of pairs, for a linear map the usual one. -/
def pairTrace {R : Type*} [CommRing R] (f : Perm (R × R)) : R := (f (1, 0)).1 + (f (0, 1)).2

/-- Jones's value `t + t⁻¹ + tr ψ` of a closed three-strand braid of writhe zero, at the word `(σ₀σ₁⁻¹)³`. -/
theorem borromean_burau_trace {R : Type*} [CommRing R] (t : Rˣ) :
    t + ↑t⁻¹ + pairTrace ((burau0 t * (burau1 t)⁻¹) ^ 3) =
      -(t : R) ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * ↑t⁻¹ + 3 * (↑t⁻¹ : R) ^ 2 - (↑t⁻¹ : R) ^ 3 := by
  have h : (t : R) * ↑t⁻¹ = 1 := t.mul_inv
  simp [pairTrace, pow_succ, Perm.mul_apply, Perm.inv_def, burau0, burau1]
  linear_combination 2 * h

theorem burau_braid {R : Type*} [CommRing R] (t : Rˣ) : burau0 t * burau1 t * burau0 t = burau1 t * burau0 t * burau1 t := by
  ext v <;> simp [burau0, burau1] <;> ring

end QOU.BraidKnot.VirtualSubwords
