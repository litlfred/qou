/-
The letters of a datum of strands and lines, and the traces over one generation.

A strand of degree `k i` contributes `k i` letters. On the torus of its symmetry group the letters
have weights `a i j` with `∑ j, a i j = 0`, and a line with charge `c i` shifts all of them by
`c i * t`. The first theorem computes the sum of all letters. The others compute the traces of
degree two and three over the even part of the exterior algebra of `N` letters: they see the sum of
squares, and they never see the sum of cubes.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Ring

open Finset

namespace QOU.StandardModel.LettersOfADatum

variable {R : Type*} [CommRing R]

/-- The sum of the letters of a datum is the sum of degree times charge, times the parameter of
the line. So it vanishes for every parameter when `∑ k i * c i = 0`, the relation of axiom S1. -/
theorem sum_letters {σ : Type*} [Fintype σ] (k : σ → ℕ) (a : (i : σ) → Fin (k i) → R)
    (c : σ → R) (t : R) (ha : ∀ i, ∑ j, a i j = 0) :
    ∑ i, ∑ j, (a i j + c i * t) = (∑ i, (k i : R) * c i) * t := by
  simp only [sum_add_distrib, ha, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, zero_add,
    sum_mul, mul_assoc]

variable {ι : Type*} [DecidableEq ι] (x : ι → R)

private theorem split (s : Finset ι) (a : ι) (ha : a ∉ s) (f : ℕ → R → R) (y : R) :
    ∑ t ∈ (insert a s).powerset, f t.card (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ insert a s, x i) =
      ∑ t ∈ s.powerset, (f t.card (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i - x a) +
        f (t.card + 1) (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i + x a)) := by
  rw [sum_powerset_insert ha, ← sum_add_distrib]
  refine sum_congr rfl fun t ht => ?_
  have hat : a ∉ t := fun h => ha (mem_powerset.1 ht h)
  rw [sum_insert ha, sum_insert hat, card_insert_of_notMem hat]
  congr 2 <;> ring

private theorem alt_zero (s : Finset ι) (hs : 1 ≤ s.card) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card = 0 := by
  obtain ⟨a, u, ha, rfl, -⟩ := card_eq_succ.1 (Nat.succ_pred_eq_of_pos hs).symm
  rw [sum_powerset_insert ha, ← sum_add_distrib]
  refine sum_eq_zero fun t ht => ?_
  rw [card_insert_of_notMem fun h => ha (mem_powerset.1 ht h)]
  ring

private theorem alt_one (s : Finset ι) (hs : 2 ≤ s.card) (y : R) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card * (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) = 0 := by
  obtain ⟨a, u, ha, rfl, hu⟩ := card_eq_succ.1 (Nat.succ_pred_eq_of_pos (by omega : 0 < s.card)).symm
  rw [card_insert_of_notMem ha] at hs
  rw [split x u a ha (fun n z => (-1) ^ n * z) y, ← mul_zero (-2 * x a),
    ← alt_zero (R := R) u (by omega), mul_sum]
  exact sum_congr rfl fun t _ => by ring

private theorem alt_two (s : Finset ι) (hs : 3 ≤ s.card) (y : R) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card * (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 2 = 0 := by
  obtain ⟨a, u, ha, rfl, hu⟩ := card_eq_succ.1 (Nat.succ_pred_eq_of_pos (by omega : 0 < s.card)).symm
  rw [card_insert_of_notMem ha] at hs
  rw [split x u a ha (fun n z => (-1) ^ n * z ^ 2) y, ← mul_zero (-4 * x a),
    ← alt_one x u (by omega) y, mul_sum]
  exact sum_congr rfl fun t _ => by ring

private theorem alt_three (s : Finset ι) (hs : 4 ≤ s.card) (y : R) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card * (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 3 = 0 := by
  obtain ⟨a, u, ha, rfl, hu⟩ := card_eq_succ.1 (Nat.succ_pred_eq_of_pos (by omega : 0 < s.card)).symm
  rw [card_insert_of_notMem ha] at hs
  have h2 := alt_two x u (by omega) y
  have h0 := alt_zero (R := R) u (by omega)
  rw [split x u a ha (fun n z => (-1) ^ n * z ^ 3) y]
  calc _ = -6 * x a * ∑ t ∈ u.powerset, (-1 : R) ^ t.card *
            (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i) ^ 2 +
          -2 * x a ^ 3 * ∑ t ∈ u.powerset, (-1 : R) ^ t.card := by
        rw [mul_sum, mul_sum, ← sum_add_distrib]
        exact sum_congr rfl fun t _ => by ring
    _ = 0 := by rw [h2, h0]; ring

private theorem all_two (s : Finset ι) : ∀ y : R,
    ∑ t ∈ s.powerset, (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 2 =
      2 ^ s.card * (y ^ 2 + ∑ i ∈ s, x i ^ 2) := by
  induction s using Finset.induction_on with
  | empty => intro y; simp
  | insert a u ha ih =>
    intro y
    rw [split x u a ha (fun _ z => z ^ 2) y, card_insert_of_notMem ha, sum_insert ha]
    have h1 := ih (y - x a)
    have h2 := ih (y + x a)
    rw [sum_add_distrib]
    have e1 : ∀ t : Finset ι, y + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i - x a =
        y - x a + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i := fun t => by ring
    have e2 : ∀ t : Finset ι, y + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i + x a =
        y + x a + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i := fun t => by ring
    simp only [e1, e2, h1, h2]
    ring

private theorem all_three (s : Finset ι) : ∀ y : R,
    ∑ t ∈ s.powerset, (y + 2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 3 =
      2 ^ s.card * (y ^ 3 + 3 * y * ∑ i ∈ s, x i ^ 2) := by
  induction s using Finset.induction_on with
  | empty => intro y; simp
  | insert a u ha ih =>
    intro y
    rw [split x u a ha (fun _ z => z ^ 3) y, card_insert_of_notMem ha, sum_insert ha]
    have h1 := ih (y - x a)
    have h2 := ih (y + x a)
    rw [sum_add_distrib]
    have e1 : ∀ t : Finset ι, y + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i - x a =
        y - x a + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i := fun t => by ring
    have e2 : ∀ t : Finset ι, y + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i + x a =
        y + x a + 2 * ∑ i ∈ t, x i - ∑ i ∈ u, x i := fun t => by ring
    simp only [e1, e2, h1, h2]
    ring

omit [DecidableEq ι] in
private theorem twice_even (s : Finset ι) (f : Finset ι → R) :
    2 * ∑ t ∈ s.powerset with Even t.card, f t =
      ∑ t ∈ s.powerset, f t + ∑ t ∈ s.powerset, (-1 : R) ^ t.card * f t := by
  rw [sum_filter, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun t _ => ?_
  split_ifs with h
  · rw [h.neg_one_pow]; ring
  · rw [(Nat.not_even_iff_odd.1 h).neg_one_pow]; ring

/-- **Degree two.** For at least three letters, the trace of the square over the even subsets is a
multiple of the sum of squares of all letters, whatever strand they belong to. The weight of a
subset is measured from half the sum of all letters, and it is doubled to avoid division. -/
theorem even_trace_sq (s : Finset ι) (hs : 3 ≤ s.card) :
    2 * ∑ t ∈ s.powerset with Even t.card, (2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 2 =
      2 ^ s.card * ∑ i ∈ s, x i ^ 2 := by
  have h1 := all_two x s 0
  have h2 := alt_two x s hs 0
  simp only [zero_add] at h1 h2
  rw [twice_even, h1, h2]
  ring

/-- **Degree three.** For at least four letters, the trace of the cube over the even subsets is
zero for all weights. So one generation gives no equation of degree three. -/
theorem even_trace_cube (s : Finset ι) (hs : 4 ≤ s.card) :
    2 * ∑ t ∈ s.powerset with Even t.card, (2 * ∑ i ∈ t, x i - ∑ i ∈ s, x i) ^ 3 = 0 := by
  have h1 := all_three x s 0
  have h2 := alt_three x s hs 0
  simp only [zero_add] at h1 h2
  rw [twice_even, h1, h2]
  ring

end QOU.StandardModel.LettersOfADatum
