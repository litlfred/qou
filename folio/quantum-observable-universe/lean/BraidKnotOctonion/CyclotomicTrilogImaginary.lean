import Mathlib.NumberTheory.BernoulliPolynomials
import MathlibExt.Polylogarithm

/-!
# Algebraic Bernoulli-polynomial evaluation for the cyclotomic trilogarithm

Algebraic polynomial identity underlying `prop:cyclotomic-trilog-imaginary-closed-form`:
1. `bernoulli3_cleared` — cleared-denominator `[CommRing R]` factorisation
   `2 x³ − 3 x² + x = x (x − 1)(2 x − 1)`.
2. `bernoulli3_eval` — evaluation of the third Bernoulli polynomial `B₃(x)` over any
   characteristic-zero field `[Field K] [CharZero K]`.
3. `imLi3ZetaPredicted_eq_bernoulli3` — algebraic identification of the predicted
   cyclotomic trilogarithm coefficient `(n − 1)(n − 2) / (3 n³)` with `(4 / 3) B₃(1 / n)`
   over `[Field K] [CharZero K]`.

The archimedean Fourier-series theorem `imLi3_zeta_hasSum` lives in
`QOU.Transcendental.BraidKnotOctonion.CyclotomicTrilogImaginaryReal`.

-- Ref: [lewin1981] Polylogarithms and Associated Functions, Ch. 7
-/

set_option autoImplicit false

namespace QOU.BraidKnot.CyclotomicTrilogImaginary

open QOU.Infra.Polylogarithm

/-- Cleared-denominator factorisation of `2 B₃(x)` over any commutative ring `[CommRing R]`. -/
theorem bernoulli3_cleared {R : Type*} [CommRing R] (x : R) :
    2 * x ^ 3 - 3 * x ^ 2 + x = x * (x - 1) * (2 * x - 1) := by
  ring

/-- Evaluation of the third Bernoulli polynomial `B₃(x) = x³ − (3/2)x² + (1/2)x` over any
characteristic-zero field `[Field K] [CharZero K]`. -/
theorem bernoulli3_eval {K : Type*} [Field K] [CharZero K] (x : K) :
    Polynomial.eval x (Polynomial.map (algebraMap ℚ K) (Polynomial.bernoulli 3))
      = x ^ 3 - 3 / 2 * x ^ 2 + 1 / 2 * x := by
  simp [Polynomial.bernoulli, Finset.sum_range_succ, bernoulli, bernoulli'_two,
    bernoulli'_three, Nat.choose]
  ring

/-- Algebraic relation between `imLi3ZetaPredicted` and `B₃(1/n)` over `[Field K] [CharZero K]`:
for `n ≠ 0`, `imLi3ZetaPredicted n p = (2 / 3) * p * B₃(1 / n)`. -/
theorem imLi3ZetaPredicted_eq_bernoulli3 {K : Type*} [Field K] [CharZero K]
    (n : K) (hn : n ≠ 0) (p : K) :
    imLi3ZetaPredicted n p
      = (2 / 3 : K) * p *
          Polynomial.eval (1 / n) (Polynomial.map (algebraMap ℚ K) (Polynomial.bernoulli 3)) := by
  rw [bernoulli3_eval]
  unfold imLi3ZetaPredicted
  field_simp [hn]
  ring

end QOU.BraidKnot.CyclotomicTrilogImaginary
