import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The error of the quadratic law on the filtration by `δ - 2`

`s_n = qⁿ + q⁻ⁿ` lies in the vacuum ring: `s_0 = 2`, `s_1 = δ`, `s_{n+2} = δ s_{n+1} - s_n`. Put
`t = δ - 2`. Then `s_n - 2` is a polynomial in `t` with natural number coefficients, whose first two
terms are `n² t` and `n²(n² - 1)/12 · t²`. So the error of a truncation at order `J` is an explicit
multiple of `t^J`, over any commutative ring, and in an ordered commutative ring with `0 ≤ t ≤ 1` it
lies between `0` and `t^J` times a natural number. The order need not be archimedean: `t` may be
infinitesimal.

* `loop_eq`: `s_n = 2 + P_n(t)`.
* `loop_error`: the exact error at order `J`.
* `P_coeff_one`, `P_coeff_two`: the first two coefficients.
* `error_bounds`: the two-sided bound.
-/

namespace QOU.PreTranscription.T2LoopFiltrationError

open Polynomial Finset

/-- `s_n` as a function of `t = δ - 2`. -/
def loop {R : Type*} [CommRing R] (t : R) : ℕ → R
  | 0 => 2
  | 1 => 2 + t
  | n + 2 => (2 + t) * loop t (n + 1) - loop t n

/-- `(P_n, P_{n+1} - P_n)`, with natural number coefficients. -/
noncomputable def pair : ℕ → ℕ[X] × ℕ[X]
  | 0 => (0, X)
  | n + 1 => ((pair n).1 + (pair n).2, (pair n).2 + X * (2 + ((pair n).1 + (pair n).2)))

/-- The polynomial `P_n` with `s_n = 2 + P_n(t)`. -/
noncomputable def P (n : ℕ) : ℕ[X] := (pair n).1

/-- The value of a polynomial with natural number coefficients. -/
noncomputable def val {R : Type*} [CommSemiring R] (t : R) (p : ℕ[X]) : R := p.eval₂ (Nat.castRingHom R) t

section Ring
variable {R : Type*} [CommRing R] (t : R)

theorem loop_pair : ∀ n, loop t n = 2 + val t (pair n).1 ∧
    loop t (n + 1) = 2 + val t (pair n).1 + val t (pair n).2
  | 0 => by simp [loop, pair, val]
  | n + 1 => by
      obtain ⟨h1, h2⟩ := loop_pair n
      refine ⟨by rw [h2]; simp only [pair, val, eval₂_add]; ring, ?_⟩
      have h3 : val t (pair (n + 1)).2 = val t (pair n).2 + t * (2 + (val t (pair n).1 + val t (pair n).2)) := by
        simp only [pair, val, eval₂_add, eval₂_mul, eval₂_X, eval₂_ofNat]
      have h4 : val t (pair (n + 1)).1 = val t (pair n).1 + val t (pair n).2 := by
        simp only [pair, val, eval₂_add]
      rw [h3, h4]
      change (2 + t) * loop t (n + 1) - loop t n = _
      rw [h1, h2]; ring

/-- `s_n = 2 + P_n(t)`. -/
theorem loop_eq (n : ℕ) : loop t n = 2 + val t (P n) := (loop_pair t n).1

/-- The part of `p` from order `J` on, divided by `X^J`. -/
noncomputable def tail (J : ℕ) (p : ℕ[X]) : ℕ[X] := divX^[J] p

theorem val_split (p : ℕ[X]) : ∀ J, val t p = (∑ j ∈ range J, (p.coeff j : R) * t ^ j) + t ^ J * val t (tail J p)
  | 0 => by simp [tail]
  | J + 1 => by
      have hc : (tail J p).coeff 0 = p.coeff J := by
        have : ∀ (J m : ℕ) (p : ℕ[X]), (tail J p).coeff m = p.coeff (m + J) := by
          intro J
          induction J with
          | zero => intro m p; simp [tail]
          | succ J ih =>
              intro m p
              rw [tail, Function.iterate_succ_apply', coeff_divX]
              rw [show (divX^[J] p) = tail J p from rfl, ih]; congr 1; ring
        simpa using this J 0 p
      have h : val t (tail J p) = t * val t (tail (J + 1) p) + (p.coeff J : R) := by
        conv_lhs => rw [← X_mul_divX_add (tail J p)]
        rw [hc, tail, tail, Function.iterate_succ_apply']
        simp [val, eval₂_add, eval₂_mul]
      rw [val_split p J, h, sum_range_succ]; ring

/-- **The exact error at order `J`**, over any commutative ring. -/
theorem loop_error (n J : ℕ) : loop t n - 2 - ∑ j ∈ range J, ((P n).coeff j : R) * t ^ j =
    t ^ J * val t (tail J (P n)) := by
  rw [loop_eq, val_split t (P n) J]; ring

end Ring

theorem pair_coeffs : ∀ n, (pair n).1.coeff 0 = 0 ∧ (pair n).2.coeff 0 = 0 ∧
    (pair n).1.coeff 1 = n ^ 2 ∧ (pair n).2.coeff 1 = 2 * n + 1 ∧
    12 * (pair n).1.coeff 2 + n ^ 2 = n ^ 4 ∧ 6 * (pair n).2.coeff 2 = n * (n + 1) * (2 * n + 1)
  | 0 => by simp [pair, coeff_X]
  | n + 1 => by
      obtain ⟨a0, b0, a1, b1, a2, b2⟩ := pair_coeffs n
      have two0 : (2 : ℕ[X]).coeff 0 = 2 := by simp
      have two1 : (2 : ℕ[X]).coeff 1 = 0 := by
        rw [show (2 : ℕ[X]) = C 2 from rfl, coeff_C]; simp
      refine ⟨by simp [pair, a0, b0], by simp [pair, b0], by simp [pair, a1, b1]; ring, ?_, ?_, ?_⟩
      · simp only [pair, coeff_add, coeff_X_mul, a0, b0, b1, two0]; ring
      · simp only [pair, coeff_add]; nlinarith [a2, b2]
      · simp only [pair, coeff_add, coeff_X_mul, two1, a1, b1]; nlinarith [b2]

/-- The leading coefficient of the filtration is `n²`. -/
theorem P_coeff_one (n : ℕ) : (P n).coeff 1 = n ^ 2 := (pair_coeffs n).2.2.1

/-- The first correction is `n²(n² - 1)/12`. -/
theorem P_coeff_two (n : ℕ) : 12 * (P n).coeff 2 + n ^ 2 = n ^ 4 := (pair_coeffs n).2.2.2.2.1

theorem P_coeff_zero (n : ℕ) : (P n).coeff 0 = 0 := (pair_coeffs n).1

section Order
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem val_bounds {t : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) (p : ℕ[X]) :
    0 ≤ val t p ∧ val t p ≤ ((p.eval 1 : ℕ) : R) := by
  rw [val, eval₂_eq_sum_range, eval_eq_sum_range]
  push_cast
  refine ⟨sum_nonneg fun i _ => ?_, sum_le_sum fun i _ => ?_⟩
  · exact mul_nonneg (Nat.cast_nonneg _) (pow_nonneg h0 _)
  · simpa using mul_le_mul_of_nonneg_left (pow_le_one₀ h0 h1) (Nat.cast_nonneg (p.coeff i))

/-- **Exact bounds at order `J`** in any ordered commutative ring, archimedean or not. -/
theorem error_bounds {t : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) (n J : ℕ) :
    0 ≤ loop t n - 2 - ∑ j ∈ range J, ((P n).coeff j : R) * t ^ j ∧
    loop t n - 2 - ∑ j ∈ range J, ((P n).coeff j : R) * t ^ j ≤
      t ^ J * (((tail J (P n)).eval 1 : ℕ) : R) := by
  rw [loop_error]
  obtain ⟨a, b⟩ := val_bounds h0 h1 (tail J (P n))
  exact ⟨mul_nonneg (pow_nonneg h0 _) a, mul_le_mul_of_nonneg_left b (pow_nonneg h0 _)⟩

/-- The quadratic law `s_n - 2 ≈ n² t`: the error is at least `0` and at most `N t²`. -/
theorem quadratic_law {t : R} (h0 : 0 ≤ t) (h1 : t ≤ 1) (n : ℕ) :
    0 ≤ loop t n - 2 - (n : R) ^ 2 * t ∧
    loop t n - 2 - (n : R) ^ 2 * t ≤ t ^ 2 * (((tail 2 (P n)).eval 1 : ℕ) : R) := by
  have h := error_bounds h0 h1 n 2
  simpa [sum_range_succ, P_coeff_zero, P_coeff_one] using h

end Order

end QOU.PreTranscription.T2LoopFiltrationError
