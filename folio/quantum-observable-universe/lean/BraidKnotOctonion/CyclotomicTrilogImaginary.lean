import Mathlib.NumberTheory.BernoulliPolynomials
import MathlibExt.Polylogarithm

/-!
# Algebraic Bernoulli-polynomial evaluation for the cyclotomic trilogarithm

Algebraic polynomial identity underlying `prop:cyclotomic-trilog-imaginary-closed-form`:
1. `bernoulli3_cleared` — cleared-denominator `[CommRing R]` factorisation
   `2 x³ − 3 x² + x = x (x − 1)(2 x − 1)`.
2. `two_mul_bernoulli3_eval` — evaluation of the third Bernoulli polynomial `B₃(x)` over any
   commutative `ℚ`-algebra, as `2 B₃(x) = 2 x³ − 3 x² + x`.
3. `imLi3ZetaPredicted_eq_bernoulli3` — algebraic identification of the predicted
   cyclotomic trilogarithm coefficient `(n − 1)(n − 2) / (3 n³)` with `(4 / 3) B₃(1 / n)`
   over `[Field K] [CharZero K]`.

The archimedean Fourier-series theorem `imLi3_zeta_hasSum` lives in
`QOU.Transcendental.BraidKnotOctonion.CyclotomicTrilogImaginaryReal`.

-- Ref: [lewin1981] Polylogarithms and Associated Functions, Ch. 7
-/

set_option autoImplicit false

namespace QOU.BraidKnot.CyclotomicTrilogImaginary

open Polylogarithm

/-- Cleared-denominator factorisation of `2 B₃(x)` over any commutative ring `[CommRing R]`. -/
theorem bernoulli3_cleared {R : Type*} [CommRing R] (x : R) :
    2 * x ^ 3 - 3 * x ^ 2 + x = x * (x - 1) * (2 * x - 1) := by
  ring

/-- Evaluation of the third Bernoulli polynomial `B₃(x) = x³ − (3/2)x² + (1/2)x` over any
commutative `ℚ`-algebra, with the denominator cleared. -/
theorem two_mul_bernoulli3_eval {A : Type*} [CommRing A] [Algebra ℚ A] (x : A) :
    2 * Polynomial.eval x (Polynomial.map (algebraMap ℚ A) (Polynomial.bernoulli 3))
      = 2 * x ^ 3 - 3 * x ^ 2 + x := by
  have hB : (2 : Polynomial ℚ) * Polynomial.bernoulli 3
      = 2 * Polynomial.X ^ 3 - 3 * Polynomial.X ^ 2 + Polynomial.X := by
    have h2 : (2 : Polynomial ℚ) = Polynomial.C 2 := rfl
    have h3 : (3 : Polynomial ℚ) = Polynomial.C 3 := rfl
    rw [h2, h3]
    ext n
    simp [Polynomial.bernoulli, Finset.sum_range_succ, bernoulli, bernoulli'_two,
      bernoulli'_three, Nat.choose, Polynomial.coeff_X, Polynomial.coeff_X_pow,
      Polynomial.coeff_monomial]
    rcases n with _ | _ | _ | _ | n <;> norm_num
    rw [if_neg (by omega), if_neg (by omega), sub_zero]
  have := congrArg (fun p => Polynomial.eval x (Polynomial.map (algebraMap ℚ A) p)) hB
  simpa using this

/-- Algebraic relation between `imLi3ZetaPredicted` and `B₃(1/n)` over `[Field K] [CharZero K]`:
for `n ≠ 0`, `imLi3ZetaPredicted n p = (2 / 3) * p * B₃(1 / n)`. -/
theorem imLi3ZetaPredicted_eq_bernoulli3 {K : Type*} [Field K] [CharZero K]
    (n : K) (hn : n ≠ 0) (p : K) :
    imLi3ZetaPredicted n p
      = (2 / 3 : K) * p *
          Polynomial.eval (1 / n) (Polynomial.map (algebraMap ℚ K) (Polynomial.bernoulli 3)) := by
  have h := two_mul_bernoulli3_eval (1 / n)
  unfold imLi3ZetaPredicted
  have h2 : Polynomial.eval (1 / n) (Polynomial.map (algebraMap ℚ K) (Polynomial.bernoulli 3))
      = (2 * (1 / n) ^ 3 - 3 * (1 / n) ^ 2 + 1 / n) / 2 := by
    rw [eq_div_iff two_ne_zero, mul_comm, h]
  rw [h2]
  have e2 : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
  have ev : n * n⁻¹ = 1 := mul_inv_cancel₀ hn
  simp only [div_eq_mul_inv, mul_inv, one_mul, ← inv_pow]
  generalize (2 : K)⁻¹ = t2 at e2 ⊢
  generalize (3 : K)⁻¹ = t3
  generalize n⁻¹ = v at ev ⊢
  linear_combination (-n^2*p*t3*v^3 + 3*n*p*t3*v^3 - 2*p*t3*v^3) * e2
    + (2*n*p*t2*t3*v^2 - 6*p*t2*t3*v^2 + 2*p*t2*t3*v) * ev

end QOU.BraidKnot.CyclotomicTrilogImaginary
