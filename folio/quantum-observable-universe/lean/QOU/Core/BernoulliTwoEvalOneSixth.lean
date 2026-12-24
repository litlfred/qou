import Mathlib.Tactic
import Mathlib.NumberTheory.Bernoulli
import Mathlib.NumberTheory.BernoulliPolynomials

/-!
# The second Bernoulli polynomial at `1/6`

Moved out of `QOU.Transcendental.MassTheory.Li2ZetaSixSeries` by the per-theorem strangler
(name and namespace unchanged): `B₂(1/6) = 1/36`, an exact rational evaluation.
-/

namespace QOU.Archimedean.Fig8Motive

open Real

theorem bernoulli_two_eval_one_sixth :
    (Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 2)).eval (1 / 6 : ℝ) = 1 / 36 := by
  rw [Polynomial.eval_map, Polynomial.bernoulli, Polynomial.eval₂_finset_sum]
  simp [Finset.sum_range_succ, Polynomial.eval₂_monomial, bernoulli, bernoulli'_one,
    bernoulli'_two, bernoulli'_zero]
  norm_num

end QOU.Archimedean.Fig8Motive
