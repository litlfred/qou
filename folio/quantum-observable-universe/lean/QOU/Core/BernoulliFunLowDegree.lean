import Mathlib.NumberTheory.BernoulliPolynomials

/-!
# The Bernoulli polynomials `B₂` and `B₃` over any `ℚ`-algebra

Algebraic half of the real-valued `bernoulliFun_two` / `bernoulliFun_three` in
`QOU.Transcendental.MathlibExt.Polylog.Clausen`: explicit polynomial formulas, no order, no limit.
-/

set_option autoImplicit false

namespace QOU.Core.BernoulliFunLowDegree

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- `B₂(x) = x² − x + 1/6`, evaluated in any `ℚ`-algebra. -/
theorem eval_bernoulli_two (x : R) :
    ((Polynomial.bernoulli 2).map (algebraMap ℚ R)).eval x
      = x ^ 2 - x + algebraMap ℚ R (1 / 6) := by
  simp_rw [Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial,
    Finset.sum_range_zero, Polynomial.eval_zero]
  rw [zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two]
  simp
  ring_nf

/-- `B₃(x) = x³ − (3/2)x² + (1/2)x`, evaluated in any `ℚ`-algebra. -/
theorem eval_bernoulli_three (x : R) :
    ((Polynomial.bernoulli 3).map (algebraMap ℚ R)).eval x
      = x ^ 3 - algebraMap ℚ R (3 / 2) * x ^ 2 + algebraMap ℚ R (1 / 2) * x := by
  simp_rw [Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial,
    Finset.sum_range_zero, Polynomial.eval_zero]
  rw [zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 3 ≠ 1), bernoulli'_three]
  simp
  have h1 : algebraMap ℚ R 3 * algebraMap ℚ R (1 / 6) = algebraMap ℚ R (1 / 2) := by
    rw [← map_mul]; norm_num
  have h2 : algebraMap ℚ R (-1 / 2) * algebraMap ℚ R 3 = -algebraMap ℚ R (3 / 2) := by
    rw [← map_mul, ← map_neg]; norm_num
  simp only [one_div] at h1 h2 ⊢
  linear_combination x * h1 + x ^ 2 * h2

end QOU.Core.BernoulliFunLowDegree
