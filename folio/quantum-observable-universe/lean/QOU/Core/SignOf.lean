import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The sign between two elements with the same square

For `u ^ 2 = p ^ 2 ≠ 0` in a domain in which `2 ≠ 0`, `signOf u p` is `0` if `u = p` and `1` if `u = -p`. It is additive.
-/

set_option autoImplicit false

namespace QOU.Core.SignOf

variable {R : Type*} [CommRing R] [IsDomain R] [DecidableEq R]

/-- `0` if `u = p`, and `1` if not. -/
def signOf (u p : R) : ZMod 2 := if u = p then 0 else 1

omit [CommRing R] [IsDomain R] in
theorem signOf_self (p : R) : signOf p p = 0 := if_pos rfl

omit [DecidableEq R] in
theorem ne_neg_self (h2 : (2 : R) ≠ 0) {p : R} (hp : p ≠ 0) : -p ≠ p := fun h =>
  (mul_ne_zero h2 hp) (by linear_combination -h)

theorem signOf_neg_self (h2 : (2 : R) ≠ 0) {p : R} (hp : p ≠ 0) : signOf (-p) p = 1 := if_neg (ne_neg_self h2 hp)

theorem signOf_mul (h2 : (2 : R) ≠ 0) {u p u' p' : R} (hp : p ≠ 0) (hp' : p' ≠ 0) (h : u ^ 2 = p ^ 2) (h' : u' ^ 2 = p' ^ 2) :
    signOf (u * u') (p * p') = signOf u p + signOf u' p' := by
  have h0 := mul_ne_zero hp hp'
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h with rfl | rfl <;> rcases sq_eq_sq_iff_eq_or_eq_neg.1 h' with rfl | rfl
  · simp [signOf_self]
  · rw [mul_neg, signOf_neg_self h2 h0, signOf_self, signOf_neg_self h2 hp', zero_add]
  · rw [neg_mul, signOf_neg_self h2 h0, signOf_self, signOf_neg_self h2 hp, add_zero]
  · rw [neg_mul_neg, signOf_self, signOf_neg_self h2 hp, signOf_neg_self h2 hp']; rfl

theorem signOf_neg (h2 : (2 : R) ≠ 0) {u p : R} (hp : p ≠ 0) (h : u ^ 2 = p ^ 2) : signOf u (-p) = signOf u p + 1 := by
  have := signOf_mul h2 hp (neg_ne_zero.2 one_ne_zero) h (show (1 : R) ^ 2 = (-1) ^ 2 by ring)
  rw [mul_one, mul_neg, mul_one] at this
  rw [this]
  congr 1
  exact if_neg fun e => ne_neg_self h2 one_ne_zero e.symm

/-- Around a closed product. -/
theorem signOf_eq_of_mul (h2 : (2 : R) ≠ 0) {u p u' p' u'' p'' : R} (hp : p ≠ 0) (hp' : p' ≠ 0) (h : u ^ 2 = p ^ 2) (h' : u' ^ 2 = p' ^ 2)
    (hu : u'' = u * u') (hq : p'' = p * p') : signOf u'' p'' = signOf u p + signOf u' p' := by
  rw [hu, hq, signOf_mul h2 hp hp' h h']

end QOU.Core.SignOf
