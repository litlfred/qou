import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The closure value of a meson whose strands make `g` full twists

The quark and the antiquark make `g` full twists around each other, and an operator `X` that
commutes with braids is read by closing the braid, `tr (σ^(2g) X) / tr (σ^(2g))`. On two strands
`σ = q e - p (1 - e)`, with `p = q⁻¹` and `e` the projection on spin 1; `X` is `a` on spin 1 and `b` on
spin 0. The quantum traces of `e` and `1 - e` are `[3]` and `1`. No measured value appears here.
These are statements about this closure value. It is not an energy: separate groups do not add in it.

* `closure`: numerator and denominator in closed form.
* `value_eq`: with `b = 0` the value is `a [3] q^(4g)` over `[3] q^(4g) + 1`, cleared.
* `quotient_geometric`: the quotients `r_g = p^(4g)`, in which the value is `a [3] / ([3] + r_g)`,
  are geometric in `g`.
* `two_to_one_lt`: for `q > 1` two twists give less than `4/3` of the value of one twist.
* `one_lt_two`: for `q > 1` two twists give more than one.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.GenerationCrossingClosure

section Closed

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `[3] = q² + 1 + q⁻²`. -/
def three (q p : R) : R := q ^ 2 + 1 + p ^ 2

theorem pow_two_mul {e : A} (he : e * e = e) (q p : R) (g : ℕ) :
    (q • e - p • (1 - e)) ^ (2 * g) = q ^ (2 * g) • e + p ^ (2 * g) • (1 - e) := by
  have h1 : e * (1 - e) = 0 := by rw [mul_sub, mul_one, he, sub_self]
  have h2 : (1 - e) * e = 0 := by rw [sub_mul, one_mul, he, sub_self]
  have h3 : (1 - e) * (1 - e) = 1 - e := by rw [mul_sub, mul_one, h2, sub_zero]
  have sq : (q • e - p • (1 - e)) ^ 2 = q ^ 2 • e + p ^ 2 • (1 - e) := by
    generalize 1 - e = u at h1 h2 h3
    rw [pow_two, pow_two q, pow_two p, sub_mul, mul_sub, mul_sub]
    simp only [smul_mul_smul_comm, he, h1, h2, h3, smul_zero]
    abel
  induction g with
  | zero => simp
  | succ g ih =>
    rw [mul_add, mul_one, pow_add, ih, sq]
    generalize 1 - e = u at h1 h2 h3
    rw [add_mul, mul_add, mul_add]
    simp only [smul_mul_smul_comm, he, h1, h2, h3, smul_zero, add_zero, zero_add, ← pow_add]

/-- **The closure of `g` full twists with `X = a e + b (1 - e)` inserted.** `b = a = 1` gives the
denominator. -/
theorem closure (tr : A →+ R) (hs : ∀ (r : R) x, tr (r • x) = r * tr x) {e : A} (he : e * e = e)
    (q p a b : R) (h1 : tr e = three q p) (h0 : tr (1 - e) = 1) (g : ℕ) :
    tr ((q • e - p • (1 - e)) ^ (2 * g) * (a • e + b • (1 - e))) =
      a * three q p * q ^ (2 * g) + b * p ^ (2 * g) := by
  have e1 : e * (1 - e) = 0 := by rw [mul_sub, mul_one, he, sub_self]
  have e2 : (1 - e) * e = 0 := by rw [sub_mul, one_mul, he, sub_self]
  have e3 : (1 - e) * (1 - e) = 1 - e := by rw [mul_sub, mul_one, e2, sub_zero]
  have : (q ^ (2 * g) • e + p ^ (2 * g) • (1 - e)) * (a • e + b • (1 - e)) =
      (q ^ (2 * g) * a) • e + (p ^ (2 * g) * b) • (1 - e) := by
    rw [add_mul, mul_add, mul_add]
    simp only [smul_mul_smul_comm, he, e1, e2, e3, smul_zero, add_zero, zero_add]
  rw [pow_two_mul he, this, map_add, hs, hs, h1, h0]
  ring

/-- **The value, cleared**: numerator times `[3] + p^(4g)` is `a [3]` times the denominator. -/
theorem value_eq (q p a : R) (hqp : q * p = 1) (g : ℕ) :
    (a * three q p * q ^ (2 * g) + 0 * p ^ (2 * g)) * (three q p + p ^ (4 * g)) =
      a * three q p * (1 * three q p * q ^ (2 * g) + 1 * p ^ (2 * g)) := by
  have h : q ^ (2 * g) * p ^ (4 * g) = p ^ (2 * g) := by
    rw [show 4 * g = 2 * g + 2 * g by ring, pow_add, ← mul_assoc, ← mul_pow, hqp, one_pow, one_mul]
  linear_combination a * three q p * h

theorem quotient_geometric (p : R) (g : ℕ) :
    p ^ (4 * g) * p ^ (4 * (g + 2)) = (p ^ (4 * (g + 1))) ^ 2 := by
  ring

end Closed

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem inv_lt_one {q p : K} (hqp : q * p = 1) (hq : 1 < q) : 0 < p ∧ p < 1 := by
  have hp : 0 < p := by
    by_contra h
    have : q * p ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (not_lt.1 h)
    linarith
  exact ⟨hp, by nlinarith⟩

/-- **Two twists against one: below `4/3`.** The values are `a [3] / ([3] + p^(4g))`, so the claim is
`3 ([3] + p⁴) < 4 ([3] + p⁸)`. -/
theorem two_to_one_lt {q p : K} (hqp : q * p = 1) (hq : 1 < q) :
    3 * (three q p + p ^ (4 * 1)) < 4 * (three q p + p ^ (4 * 2)) := by
  obtain ⟨h0, h1⟩ := inv_lt_one hqp hq
  have h4 : p ^ 4 < 1 := pow_lt_one₀ h0.le h1 (by norm_num)
  have h3 : 3 < three q p := by
    have : 0 < (q - p) ^ 2 := by have : 0 < q - p := by linarith
                                 positivity
    unfold three
    nlinarith
  have h8 : 0 < p ^ 8 := by positivity
  norm_num
  linarith

theorem one_lt_two {q p : K} (hqp : q * p = 1) (hq : 1 < q) :
    three q p + p ^ (4 * 2) < three q p + p ^ (4 * 1) := by
  obtain ⟨h0, h1⟩ := inv_lt_one hqp hq
  have := pow_lt_pow_right_of_lt_one₀ h0 h1 (show 4 * 1 < 4 * 2 by norm_num)
  linarith

end Order

end QOU.EightfoldWay.GenerationCrossingClosure
