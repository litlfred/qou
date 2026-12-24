import Mathlib.Tactic

/-!
# QOU.MassTheory.ReceiverUnitCount — how many connected clusters sequential capture makes

Sequential capture puts a bond `(i, j)`, `i < j`, into the receiver `j`. The connected
multiplicative cumulants of the bond traces live on two kinds of cluster (rounds 2–8 of the
sequential-capture audit): a pair of bonds into one receiver, and a closed triangle. This file
counts them. It uses no measured number.

* `sum_choose_two_range`: on the complete capture graph receiver `j` has in-degree `j`, so the
  same-receiver pairs number `∑_{j<A} C(j,2) = C(A,3)`.
* `sum_choose_two_le`: if every receiver has in-degree at most `d`, they number at most
  `A · C(d,2)`, which is linear in `A`.
* `bounded_lt_complete`: for `A ≥ 2d + 3` the complete count exceeds the bounded one, for every
  `d`. So no per-nucleon bound uniform in `A` can come from the complete graph.
* `card_triangles_le`: a triangle `{(i,j),(i,k),(j,k)}` contains the same-receiver pair
  `{(i,k),(j,k)}`, so on any capture relation triangles are no more numerous than those pairs.

Grouping all bonds into one receiver as a single unit changes which clusters are counted, not
how many pairs exist; the two counts above are the ones a per-receiver resummation inherits.
-/

namespace QOU.MassTheory.ReceiverUnitCount

open Finset

/-- Complete sequential capture: `∑_{j<A} C(j,2) = C(A,3)`. -/
theorem sum_choose_two_range (A : ℕ) : ∑ j ∈ range A, j.choose 2 = A.choose 3 := by
  induction A with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih, Nat.choose_succ_succ' n 2]
    ring

/-- Bounded in-degree: if every receiver in `s` has in-degree at most `d`, the same-receiver
pairs number at most `|s| · C(d,2)`. -/
theorem sum_choose_two_le {ι : Type*} (s : Finset ι) (k : ι → ℕ) (d : ℕ)
    (hk : ∀ j ∈ s, k j ≤ d) : ∑ j ∈ s, (k j).choose 2 ≤ s.card * d.choose 2 := by
  calc ∑ j ∈ s, (k j).choose 2 ≤ ∑ _j ∈ s, d.choose 2 :=
        sum_le_sum fun j hj => Nat.choose_le_choose 2 (hk j hj)
    _ = s.card * d.choose 2 := by simp

/-- `6 · C(A,3) = A (A-1) (A-2)`. -/
theorem six_mul_choose_three (A : ℕ) : 6 * A.choose 3 = A * (A - 1) * (A - 2) := by
  have h := Nat.descFactorial_eq_factorial_mul_choose A 3
  simp [Nat.descFactorial, Nat.factorial] at h
  rw [← h]
  ring

/-- `2 · C(d,2) = d (d-1)`. -/
theorem two_mul_choose_two (d : ℕ) : 2 * d.choose 2 = d * (d - 1) := by
  have h := Nat.descFactorial_eq_factorial_mul_choose d 2
  simp [Nat.descFactorial, Nat.factorial] at h
  rw [← h]
  ring

/-- For every in-degree cap `d`, the complete capture graph has more same-receiver pairs than
any capture graph of in-degree at most `d` once `A ≥ 2d + 3`. -/
theorem bounded_lt_complete (d A : ℕ) (hA : 2 * d + 3 ≤ A) :
    A * d.choose 2 < ∑ j ∈ range A, j.choose 2 := by
  rw [sum_choose_two_range]
  have h6 := six_mul_choose_three A
  have h2 := two_mul_choose_two d
  obtain ⟨B, rfl⟩ : ∃ B, A = B + 2 := ⟨A - 2, by omega⟩
  have hB : 2 * d + 1 ≤ B := by omega
  simp only [show B + 2 - 1 = B + 1 by omega, show B + 2 - 2 = B by omega] at h6
  have hd : d * (d - 1) ≤ d * d := Nat.mul_le_mul_left d (Nat.sub_le d 1)
  have key : 3 * (d * d) < (B + 1) * B := by nlinarith
  nlinarith

variable {A : ℕ} (E : Fin A → Fin A → Prop) [DecidableRel E]

/-- Same-receiver pairs `{(i,k),(j,k)}` with `i < j < k`, as triples `(i, j, k)`. -/
def samePairs : Finset (Fin A × Fin A × Fin A) :=
  univ.filter fun t => t.1 < t.2.1 ∧ t.2.1 < t.2.2 ∧ E t.1 t.2.2 ∧ E t.2.1 t.2.2

/-- Closed triangles `{(i,j),(i,k),(j,k)}` with `i < j < k`. -/
def triangles : Finset (Fin A × Fin A × Fin A) :=
  univ.filter fun t =>
    (t.1 < t.2.1 ∧ t.2.1 < t.2.2 ∧ E t.1 t.2.2 ∧ E t.2.1 t.2.2) ∧ E t.1 t.2.1

/-- Each triangle contains the same-receiver pair into its top vertex. -/
theorem card_triangles_le : (triangles E).card ≤ (samePairs E).card :=
  card_le_card fun t ht => by
    simp only [triangles, samePairs, mem_filter, mem_univ, true_and] at ht ⊢
    exact ht.1

end QOU.MassTheory.ReceiverUnitCount
