import Mathlib.NumberTheory.ZetaValues

/-!
# The Bernoulli polynomials `B₂` and `B₃` on `ℝ`

Moved out of `QOU.Transcendental.Polylog.Clausen` by the per-theorem strangler (names and
namespace unchanged): explicit polynomial formulas, no limit or integral.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Polylog.Clausen

open Real Set

/-- The second Bernoulli polynomial: `B₂(x) = x² − x + 1/6`. -/
theorem bernoulliFun_two (x : ℝ) : bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
  simp_rw [bernoulliFun, Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial]
  rw [Finset.sum_range_zero, Polynomial.eval_zero, zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two]
  norm_num
  ring

/-- The third Bernoulli polynomial: `B₃(x) = x³ − (3/2)x² + (1/2)x`. -/
theorem bernoulliFun_three (x : ℝ) : bernoulliFun 3 x = x ^ 3 - 3 / 2 * x ^ 2 + 1 / 2 * x := by
  simp_rw [bernoulliFun, Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial]
  rw [Finset.sum_range_zero, Polynomial.eval_zero, zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 3 ≠ 1), bernoulli'_three]
  norm_num
  ring

end QOU.Transcendental.Polylog.Clausen
