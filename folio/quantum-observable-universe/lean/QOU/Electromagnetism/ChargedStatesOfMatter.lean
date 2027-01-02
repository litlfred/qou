/-
Copyright (c) 2027 The qou authors. Released under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import MathlibExt.QStepBasic

/-!
# The charged states of matter and the product `[9][10]`

Exact identities for the question whether `[9][10]` counts the charged states of matter.
Note: `docs/audits/2027-01-02-charged-states-of-matter.md`.

Everything is over a commutative ring. `[n]` is `qIntSym x y n`, the sum of `x^i y^j` with
`i + j = n - 1`, for any two elements `x`, `y`. The case of the note is `x = q`, `y = q⁻¹`.

* `string_of_letters`: with the charges `e` on the letters of a strand of degree `d`, and `-d` on
  those of a strand of degree `e`, the weighted letters form one string, `[d + e]`.
* `generation_character`: the 15 charged states of one generation add up to `[3][5]`.
* `generation_line_one`: if the line has weight 1, they add up to `[3][5]` at half steps.
* `gear`: `[a b] = [a] [b]`, the second in `x^a, y^a`, for all `a` and `b`.
* `nine_ten`: `[9][10] = [3][5] (x^6 + x^3 y^3 + y^6) (x^5 + y^5)`; the two steps come from `gear`.
* `even_eq_odd`: if one letter has weight one, the even and the odd exterior states have the same
  character. So matter and antimatter have equal characters, with no shift between them.
* `no_common_shift`: a weight that multiplies and is the same on all charged matter positions is 1.
* `sum_sq_string`, `sum_sq_product`: the sum of the squared weights, against the number of states.

None of this says that the product is a strength of the electric force.
-/

set_option autoImplicit false

namespace QOU.Electromagnetism.ChargedStatesOfMatter

open Finset
open QStep (qIntSym)

section Ring

variable {R : Type*} [CommRing R]

/-- **One string.** The letters of a strand of degree `d`, shifted by `e`, and those of a strand of
degree `e`, shifted by `-d`, have the weights of one strand of degree `d + e`. -/
theorem string_of_letters (x y : R) (d e : ℕ) :
    x ^ e * qIntSym x y d + y ^ d * qIntSym x y e = qIntSym x y (d + e) := by
  induction e with
  | zero => simp
  | succ e ih =>
    rw [← Nat.add_assoc, QStep.qIntSym_succ x y (d + e), QStep.qIntSym_succ x y e, ← ih]
    ring

/-- **One generation.** Quark doublet, up antiquark, down antiquark, lepton doublet and positron,
with the places of `V` and `W` and the weight `q^(6Y)`, for `x = q`, `y = q⁻¹`: the 15 states add up
to `[3][5]`. -/
theorem generation_character {x y : R} (h : x * y = 1) :
    x * (qIntSym x y 3 * qIntSym x y 2) + y ^ 4 * qIntSym x y 3 + x ^ 2 * qIntSym x y 3
      + y ^ 3 * qIntSym x y 2 + x ^ 6 = qIntSym x y 3 * qIntSym x y 5 := by
  rw [← string_of_letters x y 3 2]
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  linear_combination
    (-2 * x * y ^ 3 - y ^ 4 - 2 * x ^ 4 - 3 * x ^ 3 * y - 3 * x ^ 2 * y ^ 2) * h

/-- **The line with weight 1.** Then the same 15 states add up to `[3][5]` at half steps: here `x` and
`y` are square roots of `q` and `q⁻¹`. -/
theorem generation_line_one {x y : R} (h : x * y = 1) :
    qIntSym (x ^ 2) (y ^ 2) 3 * qIntSym (x ^ 2) (y ^ 2) 2 + 2 * qIntSym (x ^ 2) (y ^ 2) 3
      + qIntSym (x ^ 2) (y ^ 2) 2 + 1 = qIntSym x y 3 * qIntSym x y 5 := by
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  linear_combination
    ((-1) * x ^ 1 * y ^ 3 + (-1) * x ^ 3 * y ^ 1 + (-2) * x ^ 0 * y ^ 4 + (-3) * x ^ 2 * y ^ 2 + (-2) * x ^ 4 * y ^ 0 + (-1) * x ^ 1 * y ^ 1 + (-1) * x ^ 0 * y ^ 2 + (-1) * x ^ 2 * y ^ 0 + (-1) * x ^ 0 * y ^ 0) * h

/-- **The gear.** `[a b] = [a] [b]`, the second factor in `x^a, y^a`. -/
theorem gear (x y : R) (a b : ℕ) :
    qIntSym x y (a * b) = qIntSym x y a * qIntSym (x ^ a) (y ^ a) b := by
  induction b with
  | zero => simp
  | succ b ih =>
    have h1 : qIntSym (x ^ a) (y ^ a) 1 = 1 := by simp [qIntSym]
    rw [Nat.mul_succ, ← string_of_letters x y (a * b) a, ← string_of_letters (x ^ a) (y ^ a) b 1,
      ih, h1, pow_mul]
    ring

/-- **The product.** The steps `q^6` and `q^5` of the note are those of `[3 * 3]` and `[5 * 2]`. -/
theorem nine_ten (x y : R) :
    qIntSym x y 9 * qIntSym x y 10
      = qIntSym x y 3 * qIntSym x y 5 * (x ^ 6 + x ^ 3 * y ^ 3 + y ^ 6) * (x ^ 5 + y ^ 5) := by
  rw [show 9 = 3 * 3 from rfl, show 10 = 5 * 2 from rfl, gear x y 3 3, gear x y 5 2]
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  ring

/-- **Matter and antimatter.** If one letter has weight 1, the signed sum over all exterior states
vanishes: the even states (matter) and the odd states (antimatter) have the same character. -/
theorem even_eq_odd {ι : Type*} [DecidableEq ι] (s : Finset ι) (w : ι → R) {i : ι} (hi : i ∈ s)
    (hw : w i = 1) : ∑ t ∈ s.powerset, (-1 : R) ^ t.card * ∏ j ∈ t, w j = 0 := by
  have h := prod_add (fun j => -w j) (fun _ => (1 : R)) s
  rw [prod_eq_zero hi (by rw [hw]; ring)] at h
  rw [h]
  refine sum_congr rfl fun t _ => ?_
  rw [prod_const_one, mul_one, prod_neg]

end Ring

/-- **No common shift.** A weight that multiplies over the levels, `A` for a level of `W` and `B` for
a level of `V`, and has one value `c` on the positions `(2,0)`, `(0,2)` and `(2,2)`, has `c = 1`. -/
theorem no_common_shift {G : Type*} [Group G] {A B c : G} (hA : A ^ 2 = c) (hB : B ^ 2 = c)
    (hAB : A ^ 2 * B ^ 2 = c) : c = 1 := by
  rw [hA, hB] at hAB
  exact mul_eq_left.1 hAB

/-- The sum of the squared weights of `[n]`: three times it is `n (n² - 1)`. -/
theorem sum_sq_string (c : ℤ) (n : ℕ) :
    3 * ∑ i ∈ range n, (c - 2 * (i : ℤ)) ^ 2 = (n : ℤ) * (3 * (c - ((n : ℤ) - 1)) ^ 2 + ((n : ℤ) ^ 2 - 1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    push_cast
    ring

/-- The sum of the squared weights of `[m][n]`, against its `m n` states. -/
theorem sum_sq_product (m n : ℕ) :
    3 * ∑ i ∈ range m, ∑ j ∈ range n,
        (((m : ℤ) - 1 - 2 * i) + ((n : ℤ) - 1 - 2 * j)) ^ 2 = (m : ℤ) * n * ((m : ℤ) ^ 2 + (n : ℤ) ^ 2 - 2) := by
  have h : ∀ i ∈ range m, 3 * ∑ j ∈ range n,
      (((m : ℤ) - 1 - 2 * i) + ((n : ℤ) - 1 - 2 * j)) ^ 2
        = (n : ℤ) * (3 * ((m : ℤ) - 1 - 2 * i) ^ 2 + ((n : ℤ) ^ 2 - 1)) := by
    intro i _
    have := sum_sq_string (((m : ℤ) - 1 - 2 * i) + ((n : ℤ) - 1)) n
    rw [show (((m : ℤ) - 1 - 2 * i) + ((n : ℤ) - 1)) - (n - 1) = (m : ℤ) - 1 - 2 * i by ring] at this
    rw [← this]
    congr 1
    exact sum_congr rfl fun j _ => by ring
  rw [mul_sum, sum_congr rfl h, ← mul_sum, sum_add_distrib, ← mul_sum, sum_sq_string]
  simp only [sum_const, card_range, nsmul_eq_mul]
  ring

end QOU.Electromagnetism.ChargedStatesOfMatter
