import Mathlib.NumberTheory.BernoulliPolynomials
import Mathlib.Tactic

/-!
# General Jonquière Tate-Rationality at Every Depth and Cyclotomic Root

Compiled algebraic formalisation of `prop:jonquiere-cyclotomic-tate-rationality`
over arbitrary fields of characteristic zero.

For a primitive `K`-th root of unity `ζ_K` and formal Tate period generator `τ`
(representing the `2πi` period of the formal exponential, where complex
conjugation acts by `ζ_K ↦ ζ_K⁻¹ = ζ_K^{K - 1}` and `τ ↦ -τ`), Jonquière's
polylogarithm inversion formula evaluates the wrong-parity combination
`Li_n(ζ_K) + (-1)^n Li_n(ζ_K⁻¹)` at depth `n` to the Tate-rational monomial

    jonquiereWrongParityAlg n K τ = -(τ ^ n / n!) · B_n(1 / K),

whose Tate-normalised rational coefficient is

    jonquiereTateRationalCoeff n K = - B_n(1 / K) / n!  ∈ ℚ.

This module proves unconditionally:
1. **`bernoulli_comp_one_sub` / `bernoulli_eval_one_sub`**: the Bernoulli
   polynomial reflection symmetry `B_n(1 - x) = (-1)^n · B_n(x)` for all `n : ℕ`.
2. **`jonquiere_tate_rationality`**:
   - exact factorization `jonquiereWrongParityAlg n K τ = (jonquiereTateRationalCoeff n K : F) * τ ^ n`
     separating the `ℚ`-rational Bernoulli-factorial factor from the formal Tate
     period power `τ ^ n`;
   - Galois root-inversion reciprocity between `1 / K` and `(K - 1) / K`:
     replacing `1 / K` by `(K - 1) / K` multiplies the coefficient by `(-1)^n`;
   - simultaneous conjugation invariance (`τ ↦ -τ` and `1 / K ↦ (K - 1) / K`),
     confirming reality in the `ℚ(1)` Tate twist `ℚ · τ ^ n`.
3. **`jonquiereTateRationalCoeff_three_four`**: at depth `n = 3` and `K = 4`
   (`ζ₄ = i`), `-B₃(1/4) / 3! = -1 / 128` (recovering `Im Li₃(i) = π³ / 32 = β(3)`
   upon substituting `τ = 2πi`, `(2πi)³ / (2i) = -4π³`, `(-4π³)(-1/128) = π³/32`).

-- Ref: [bloch2000] Bloch, Higher regulators, K-theory and zeta functions of elliptic curves, CRM 11 (2000)
-- Ref: [zagier1986] Zagier, Hyperbolic manifolds and special values of Dedekind zeta-functions, Invent. Math. 83 (1986)
-/

namespace QOU.BraidKnot.JonquiereCyclotomicTateRationality

open scoped Polynomial

private lemma poly_eq_of_eval_zero_and_deriv {P Q : ℚ[X]}
    (h0 : P.eval 0 = Q.eval 0)
    (hd : Polynomial.derivative P = Polynomial.derivative Q) :
    P = Q := by
  ext k
  cases k with
  | zero =>
    rwa [Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_zero_eq_eval_zero]
  | succ k =>
    have hk := congrArg (fun R : ℚ[X] => R.coeff k) hd
    simp only [Polynomial.coeff_derivative] at hk
    have hkne : ((k : ℚ) + 1) ≠ 0 := by positivity
    exact mul_right_cancel₀ hkne hk

/-- **Bernoulli polynomial reflection law** in `ℚ[X]`:
`B_n(1 - X) = (-1)^n · B_n(X)` for every `n : ℕ`. -/
theorem bernoulli_comp_one_sub (n : ℕ) :
    (Polynomial.bernoulli n).comp (1 - Polynomial.X)
      = (-1 : ℚ[X]) ^ n * Polynomial.bernoulli n := by
  induction n with
  | zero => simp
  | succ n ih =>
    apply poly_eq_of_eval_zero_and_deriv
    · simp only [Polynomial.eval_comp, Polynomial.eval_sub, Polynomial.eval_one,
        Polynomial.eval_X, sub_zero, Polynomial.bernoulli_eval_one,
        Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_neg,
        Polynomial.bernoulli_eval_zero]
      exact bernoulli'_eq_bernoulli (n + 1)
    · have h1X : Polynomial.derivative (1 - Polynomial.X : ℚ[X]) = -1 := by simp
      rw [Polynomial.derivative_comp, h1X,
        Polynomial.derivative_bernoulli_add_one,
        Polynomial.derivative_mul,
        show Polynomial.derivative ((-1 : ℚ[X]) ^ (n + 1)) = 0 from by
          rw [← Polynomial.C_1, ← map_neg, ← map_pow, Polynomial.derivative_C],
        zero_mul, zero_add,
        Polynomial.derivative_bernoulli_add_one]
      have hcomp_mul :
          (((n : ℚ[X]) + 1) * Polynomial.bernoulli n).comp (1 - Polynomial.X)
            = ((n : ℚ[X]) + 1) * (Polynomial.bernoulli n).comp (1 - Polynomial.X) := by
        rw [Polynomial.mul_comp]
        congr 1
        have hC : ((n : ℚ[X]) + 1) = Polynomial.C ((n : ℚ) + 1) := by simp
        rw [hC, Polynomial.C_comp]
      rw [hcomp_mul, ih, pow_succ]
      ring

/-- Pointwise Bernoulli reflection identity `B_n(1 - x) = (-1)^n · B_n(x)` over `ℚ`. -/
theorem bernoulli_eval_one_sub (n : ℕ) (x : ℚ) :
    (Polynomial.bernoulli n).eval (1 - x) = (-1 : ℚ) ^ n * (Polynomial.bernoulli n).eval x := by
  have h := congrArg (fun P : ℚ[X] => P.eval x) (bernoulli_comp_one_sub n)
  simpa [Polynomial.eval_comp] using h

/-- Purely rational Tate-normalised Jonquière coefficient `-B_n(x) / n! ∈ ℚ` at
cusp argument `x ∈ ℚ`. -/
noncomputable def jonquiereRationalAt (n : ℕ) (x : ℚ) : ℚ :=
  -((Polynomial.bernoulli n).eval x) / (Nat.factorial n : ℚ)

/-- Rational Tate-normalised Jonquière coefficient `-B_n(1 / K) / n! ∈ ℚ` at
cyclotomic order `K`. -/
noncomputable def jonquiereTateRationalCoeff (n K : ℕ) : ℚ :=
  jonquiereRationalAt n (1 / (K : ℚ))

/-- Algebraic Jonquière wrong-parity monomial `-(τ^n / n!) · B_n(x)` over any
characteristic-zero field `F`, carrying the formal Tate period `τ : F`. -/
noncomputable def jonquiereWrongParityAlg {F : Type*} [Field F] [CharZero F]
    (n : ℕ) (x : ℚ) (τ : F) : F :=
  -((τ ^ n / (Nat.factorial n : F)) * (((Polynomial.bernoulli n).eval x : ℚ) : F))

/-- **Theorem (`prop:jonquiere-cyclotomic-tate-rationality`).**
For every depth `n ≥ 2`, cyclotomic order `K ≥ 1`, characteristic-zero field `F`,
and formal Tate period `τ : F`:
1. `jonquiereWrongParityAlg n (1 / K) τ = (jonquiereTateRationalCoeff n K : F) * τ ^ n`
   (explicit `ℚ`-rationality in `ℚ · τ^n`);
2. `jonquiereRationalAt n ((K - 1) / K) = (-1)^n * jonquiereTateRationalCoeff n K`
   (Galois conjugate-cusp parity reciprocity `ζ_K ↔ ζ_K⁻¹`);
3. `jonquiereWrongParityAlg n ((K - 1) / K) (-τ) = jonquiereWrongParityAlg n (1 / K) τ`
   (simultaneous `τ ↦ -τ` and `1/K ↦ (K - 1)/K` conjugation invariance). -/
theorem jonquiere_tate_rationality {F : Type*} [Field F] [CharZero F]
    (n K : ℕ) (_hn : 2 ≤ n) (hK : 1 ≤ K) (τ : F) :
    jonquiereWrongParityAlg n (1 / (K : ℚ)) τ
        = (jonquiereTateRationalCoeff n K : F) * τ ^ n
      ∧ jonquiereRationalAt n (((K : ℚ) - 1) / (K : ℚ))
          = (-1 : ℚ) ^ n * jonquiereTateRationalCoeff n K
      ∧ jonquiereWrongParityAlg n (((K : ℚ) - 1) / (K : ℚ)) (-τ)
          = jonquiereWrongParityAlg n (1 / (K : ℚ)) τ := by
  have hK0 : (K : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have hsub : ((K : ℚ) - 1) / (K : ℚ) = 1 - 1 / (K : ℚ) := by
    field_simp
  have hrefl :
      (Polynomial.bernoulli n).eval (((K : ℚ) - 1) / (K : ℚ))
        = (-1 : ℚ) ^ n * (Polynomial.bernoulli n).eval (1 / (K : ℚ)) := by
    rw [hsub, bernoulli_eval_one_sub]
  refine ⟨?_, ?_, ?_⟩
  · unfold jonquiereWrongParityAlg jonquiereTateRationalCoeff jonquiereRationalAt
    push_cast
    ring
  · unfold jonquiereTateRationalCoeff jonquiereRationalAt
    rw [hrefl]
    ring
  · unfold jonquiereWrongParityAlg
    rw [hrefl, neg_eq_neg_one_mul τ, mul_pow]
    push_cast
    have hsign : ((-1 : F) ^ n) * ((-1 : F) ^ n) = 1 := by
      rw [← mul_pow]
      norm_num
    calc -((-1 : F) ^ n * τ ^ n / (Nat.factorial n : F) *
            ((-1 : F) ^ n * (((Polynomial.bernoulli n).eval (1 / (K : ℚ)) : ℚ) : F)))
        = ((-1 : F) ^ n * (-1 : F) ^ n) *
            -(τ ^ n / (Nat.factorial n : F) *
              (((Polynomial.bernoulli n).eval (1 / (K : ℚ)) : ℚ) : F)) := by
          ring
      _ = -(τ ^ n / (Nat.factorial n : F) *
            (((Polynomial.bernoulli n).eval (1 / (K : ℚ)) : ℚ) : F)) := by
          rw [hsign, one_mul]

/-- Exact rational specialization at `(n, K) = (3, 4)` (`ζ₄ = i`, Catalan depth-3
constant): `-B₃(1/4) / 3! = -1 / 128`. -/
theorem jonquiereTateRationalCoeff_three_four :
    jonquiereTateRationalCoeff 3 4 = -1 / 128 := by
  unfold jonquiereTateRationalCoeff jonquiereRationalAt Polynomial.bernoulli
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
    Polynomial.eval_add, Polynomial.eval_monomial]
  rw [bernoulli_zero, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 3 ≠ 1), bernoulli'_three]
  norm_num [Nat.factorial]

/-- Denominator-free form of the Tate-normalised Jonquière coefficient:
`n! · (-B_n(x)/n!) = -B_n(x)`. The divided-power basis `τ^{[n]} = τⁿ/n!`
carries the factorial, so the coefficient of `τ^{[n]}` is the Bernoulli value
itself and no factorial is inverted before evaluation (bean qou-dk7p). -/
theorem jonquiereRationalAt_mul_factorial (n : ℕ) (x : ℚ) :
    jonquiereRationalAt n x * (Nat.factorial n : ℚ) = -((Polynomial.bernoulli n).eval x) :=
  div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr n.factorial_ne_zero)

end QOU.BraidKnot.JonquiereCyclotomicTateRationality
