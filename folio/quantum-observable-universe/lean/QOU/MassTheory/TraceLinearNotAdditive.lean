import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# An energy that is linear in the trace is not additive

Bean `qou-twjt`, `conj:atom-word-mass-derivation`. The conjecture's trace term is `m_e ν tr(T_w)`, with a
positive integer `ν` for each word. The Markov trace is multiplicative on separate words, and the energy of
two separate systems is the sum of their energies. This file shows that the two do not fit together,
whatever integers are chosen.

* `mult_two`: if `ν₂ t² = 2 ν t` for two separate copies of a word with trace `t`, and `t` is regular, then
  `ν₂ t = 2 ν`.
* `borromean_forces_zero`: for the Borromean word, `t (h² + 4) = 4 + h² - 3 h⁴ - h⁶` with `h = q - q⁻¹`. As
  an identity in `h²`, the integers must then both be `0`. So no positive integers work for all `q`.
* `two_ge`: at one value of `q` with `t ≤ 1`, the integer of two copies is at least twice that of one,
  and equal to it only if `t = 1`.
* `copies`: for `n` separate copies, additivity asks `ν_n t^(n-1) = n ν`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.TraceLinearNotAdditive

open Polynomial nonZeroDivisors

section Ring

variable {R : Type*} [CommRing R]

/-- Two separate copies of a word with a regular trace. -/
theorem mult_two {t a b : R} (ht : t ∈ nonZeroDivisors R) (h : b * t ^ 2 = 2 * (a * t)) :
    b * t = 2 * a := by
  have : (b * t - 2 * a) * t = 0 := by linear_combination h
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp ht) _ this)

/-- `n + 1` separate copies. -/
theorem copies {t a b : R} (n : ℕ) (ht : t ∈ nonZeroDivisors R)
    (h : b * t ^ (n + 1) = (n + 1) * (a * t)) : b * t ^ n = (n + 1) * a := by
  have : (b * t ^ n - (n + 1) * a) * t = 0 := by linear_combination h
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp ht) _ this)

/-- **For the Borromean word no integers work for all `q`.** The variable `X` is `h²`. -/
theorem borromean_forces_zero {a b : ℤ}
    (h : C b * (4 + X - 3 * X ^ 2 - X ^ 3) = 2 * C a * (X + 4 : ℤ[X])) : b = 0 ∧ a = 0 := by
  have h3 := congrArg (fun p : ℤ[X] => p.eval 0) h
  have h4 := congrArg (fun p : ℤ[X] => p.eval 1) h
  simp only [eval_mul, eval_add, eval_sub, eval_pow, eval_C, eval_X, eval_ofNat] at h3 h4
  constructor <;> linarith

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- At one value of the trace at most `1`. -/
theorem two_ge {t a b : K} (h1 : t ≤ 1) (hb : 0 ≤ b) (h : b * t = 2 * a) :
    2 * a ≤ b ∧ (0 < b → b = 2 * a → t = 1) := by
  refine ⟨by rw [← h]; exact mul_le_of_le_one_right hb h1, fun hp e => ?_⟩
  apply mul_left_cancel₀ hp.ne'
  rw [h, mul_one, e]

end Order

#print axioms borromean_forces_zero
#print axioms copies
#print axioms two_ge
end QOU.MassTheory.TraceLinearNotAdditive
