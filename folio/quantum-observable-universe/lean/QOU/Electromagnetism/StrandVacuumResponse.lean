/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Order.Bounds.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The response of a charged strand to a photon field falls as `q` grows

Ref: [leitner2026] `intro-named-choices`, N64.

One strand of N64 hops on the lattice `A₄*`: five links with sum zero. A point is written with four whole numbers, and the fifth
link is `−(1,1,1,1)`. Its rest term is `2(q + p − 2)`, with `p` the inverse of `q`. Expanding the second-order response of this
strand to a slowly varying field in closed walks gives, up to a fixed positive factor, `∑ (n+1) aₙ xⁿ⁺²`. Here `aₙ` counts closed
walks of `n + 2` steps that start with a step along link 1 and a step along link 2, each in either direction, and `x (10 + 2(q + p − 2)) = 1`.

* `loops_two_pos`: such walks exist.
* `partial_gap`: a larger `x` gives a larger partial sum, by at least a fixed positive amount.
* `hop_weight_lt`: a larger `q > 1` gives a smaller `x`.
* `response_strictAnti`: so the full response, the least upper bound of the partial sums, strictly falls as `q > 1` grows.
* `response_not_constant`: a fixed positive multiple of it cannot have the same value at two such `q`.

The expansion itself is not proved here; see `docs/audits/2026-12-29-charged-strand-response.md`. Over any linearly ordered
commutative ring. No measured value.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.StrandVacuumResponse

/-- A point of the lattice. -/
abbrev Pt := ℤ × ℤ × ℤ × ℤ

/-- The ten steps, along the five links in either direction. -/
def steps : List Pt :=
  [(1, 0, 0, 0), (-1, 0, 0, 0), (0, 1, 0, 0), (0, -1, 0, 0), (0, 0, 1, 0), (0, 0, -1, 0),
    (0, 0, 0, 1), (0, 0, 0, -1), (-1, -1, -1, -1), (1, 1, 1, 1)]

/-- The number of walks of `n` steps from `x` to the origin. -/
def walks : ℕ → Pt → ℕ
  | 0, x => if x = 0 then 1 else 0
  | n + 1, x => (steps.map fun s => walks n (x + s)).sum

/-- Closed walks that start along link 1 and then link 2, in either direction, and go on for `n` steps. -/
def loops (n : ℕ) : ℕ :=
  walks n (1, 1, 0, 0) + walks n (1, -1, 0, 0) + walks n (-1, 1, 0, 0) + walks n (-1, -1, 0, 0)

theorem loops_two_pos : 0 < loops 2 := by decide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The response, summed over walks with fewer than `N` further steps. -/
def partialResponse (x : R) (N : ℕ) : R :=
  ∑ n ∈ Finset.range N, ((n + 1) * loops n : ℕ) * x ^ (n + 2)

/-- What the shortest loops add when the hop weight goes from `y` to `x`. -/
def gap (y x : R) : R := ((2 + 1) * loops 2 : ℕ) * (x ^ 4 - y ^ 4)

theorem gap_pos {y x : R} (hy : 0 ≤ y) (h : y < x) : 0 < gap y x := by
  have h₁ : (0 : R) < ((2 + 1) * loops 2 : ℕ) := by
    exact_mod_cast Nat.mul_pos (by norm_num) loops_two_pos
  exact mul_pos h₁ (sub_pos.2 (pow_lt_pow_left₀ h hy (by norm_num)))

theorem partial_mono {x : R} (hx : 0 ≤ x) : Monotone (partialResponse x) := by
  intro M N h
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h)
    fun n _ _ => mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hx _)

/-- The partial sums differ by at least the share of the shortest loops. -/
theorem partial_gap {y x : R} (hy : 0 ≤ y) (h : y < x) {N : ℕ} (hN : 3 ≤ N) :
    partialResponse y N + gap y x ≤ partialResponse x N := by
  have key : gap y x ≤ ∑ n ∈ Finset.range N,
      ((n + 1) * loops n : ℕ) * (x ^ (n + 2) - y ^ (n + 2)) := by
    refine Finset.single_le_sum (f := fun n => (((n + 1) * loops n : ℕ) : R) * (x ^ (n + 2) - y ^ (n + 2)))
      (fun n _ => ?_) (Finset.mem_range.2 (show 2 < N by omega))
    exact mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.2 (pow_le_pow_left₀ hy h.le _))
  simp only [mul_sub, Finset.sum_sub_distrib] at key
  unfold partialResponse
  linarith

/-- A larger hop weight gives a strictly larger response. -/
theorem response_lt {y x A B : R} (hy : 0 ≤ y) (h : y < x) (hA : IsLUB (Set.range (partialResponse y)) A)
    (hB : IsLUB (Set.range (partialResponse x)) B) : A < B := by
  have hA' : A ≤ B - gap y x := hA.2 <| by
    rintro _ ⟨N, rfl⟩
    have h₁ := partial_mono hy (le_max_left N 3)
    have h₂ := partial_gap hy h (le_max_right N 3)
    have h₃ := hB.1 ⟨max N 3, rfl⟩
    linarith
  linarith [gap_pos hy h]

/-- For `q > 1` the rest term grows with `q`. -/
theorem rest_term_lt {q p q' p' : R} (hq : 1 < q) (hp : q * p = 1) (hp' : q' * p' = 1) (h : q < q') :
    q + p < q' + p' := by
  have h0 : 0 < q := by linarith
  have h0' : 0 < q' := by linarith
  have h1 : 1 < q * q' := by nlinarith
  have e : q * q' * (q' + p' - (q + p)) = (q' - q) * (q * q' - 1) := by
    linear_combination q * hp' - q' * hp
  have : 0 < q * q' * (q' + p' - (q + p)) := e ▸ mul_pos (sub_pos.2 h) (sub_pos.2 h1)
  linarith [(pos_iff_pos_of_mul_pos this).1 (mul_pos h0 h0')]

/-- For `q > 1` the hop weight falls as `q` grows, and stays positive. -/
theorem hop_weight_lt {q p q' p' x x' : R} (hq : 1 < q) (hp : q * p = 1) (hp' : q' * p' = 1) (h : q < q')
    (hx : x * (10 + 2 * (q + p - 2)) = 1) (hx' : x' * (10 + 2 * (q' + p' - 2)) = 1) :
    0 < x' ∧ x' < x := by
  have hs := rest_term_lt hq hp hp' h
  have hp0 : 0 < p := (pos_iff_pos_of_mul_pos (hp ▸ one_pos : 0 < q * p)).1 (by linarith)
  have d : 0 < 10 + 2 * (q + p - 2) := by linarith
  have d' : 0 < 10 + 2 * (q' + p' - 2) := by linarith
  have x0 : 0 < x := (pos_iff_pos_of_mul_pos (hx ▸ one_pos : 0 < x * _)).2 d
  have x0' : 0 < x' := (pos_iff_pos_of_mul_pos (hx' ▸ one_pos : 0 < x' * _)).2 d'
  refine ⟨x0', ?_⟩
  have e : x - x' = x * x' * (2 * (q' + p' - (q + p))) := by
    linear_combination x' * hx - x * hx'
  have : 0 < x - x' := e ▸ mul_pos (mul_pos x0 x0') (by linarith)
  linarith

/-- **The response of the strand strictly falls as `q > 1` grows.** -/
theorem response_strictAnti {q p q' p' x x' A A' : R} (hq : 1 < q) (hp : q * p = 1) (hp' : q' * p' = 1)
    (h : q < q') (hx : x * (10 + 2 * (q + p - 2)) = 1) (hx' : x' * (10 + 2 * (q' + p' - 2)) = 1)
    (hA : IsLUB (Set.range (partialResponse x)) A) (hA' : IsLUB (Set.range (partialResponse x')) A') :
    A' < A :=
  have w := hop_weight_lt hq hp hp' h hx hx'
  response_lt w.1.le w.2 hA' hA

/-- **No fixed amount of charge makes the response a constant.** `S` is the sum of the squared charges times the fixed factor. -/
theorem response_not_constant {q p q' p' x x' A A' S : R} (hS : 0 < S) (hq : 1 < q) (hp : q * p = 1)
    (hp' : q' * p' = 1) (h : q < q') (hx : x * (10 + 2 * (q + p - 2)) = 1)
    (hx' : x' * (10 + 2 * (q' + p' - 2)) = 1) (hA : IsLUB (Set.range (partialResponse x)) A)
    (hA' : IsLUB (Set.range (partialResponse x')) A') : S * A ≠ S * A' :=
  (mul_lt_mul_of_pos_left (response_strictAnti hq hp hp' h hx hx' hA hA') hS).ne'

end QOU.Electromagnetism.StrandVacuumResponse
